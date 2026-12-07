#!/usr/bin/env python3
"""Differential execution of the bounded task/kernel IR used by LSTM/LLaMA.

Supports static counters, plain integer arithmetic and memref accesses before
lowering to Neura dataflow. Unsupported operations fail explicitly. Function
arguments have distinct buffers; aliasing and RTL execution are outside scope.
"""
import argparse
from common import require
import itertools
import json
from pathlib import Path
import random
import re

SSA = r"%[\w]+(?:#\d+)?"


def parse(text):
    root, stack = [], []
    current = root
    for raw in text.splitlines():
        line = raw.strip()
        if not line or line.startswith("//"):
            continue
        if line == "}":
            current = stack.pop()
            continue
        node = dict(line=line, body=[])
        current.append(node)
        if line.endswith("{"):
            stack.append(current)
            current = node["body"]
    require(not stack, 'not stack')
    return root


def names(lhs):
    result = []
    for token, count in re.findall(r"(%\w+)(?::(\d+))?", lhs):
        result += [token + "#" + str(i) for i in range(int(count))] if count else [token]
    return result


def clause(line, key):
    match = re.search(r"\b" + key + r"\(([^)]*)\)", line)
    return re.findall(SSA, match[1].split(" : ")[0]) if match else []


def block_args(body):
    require(body[0]["line"].startswith("^bb0("), 'body[0]["line"].startswith("^bb0(")')
    return re.findall(r"(%\w+):", body[0]["line"])


class Buffer:
    def __init__(self, shape, values):
        self.shape, self.values = shape, values

    def offset(self, indices):
        require(len(indices) == len(self.shape), 'len(indices) == len(self.shape)')
        result = 0
        for i, size in zip(indices, self.shape):
            require(0 <= i < size, (i, size, "out of bounds"))
            result = result * size + i
        return result

    def load(self, indices):
        return self.values[self.offset(indices)]

    def store(self, indices, value):
        self.values[self.offset(indices)] = value


def constant_attrs(line):
    return {k: int(v) for k, v in re.findall(r"(counter_id|lower_bound|upper_bound|step) = (-?\d+) :", line)}


def execute(nodes, env, counters=None):
    for node in nodes:
        line, body = node["line"], node["body"]
        if line.startswith("^bb"):
            continue
        lhs, op = line.split(" = ", 1) if " = " in line and not line.startswith(("neura.kernel", "taskflow.yield")) else ("", line)
        result_names = names(lhs)
        if "taskflow.task @" in op:
            values = [env[k] for key in ["dependency_read_in", "dependency_write_in", "value_inputs"] for k in clause(op, key)]
            args = block_args(body)
            require(len(args) == len(values), 'len(args) == len(values)')
            local = dict(env, **dict(zip(args, values)))
            returned = execute(body, local)
            require(len(returned) == len(result_names), 'len(returned) == len(result_names)')
            env.update(zip(result_names, returned))
        elif op.startswith("taskflow.counter"):
            pass  # The corresponding Neura counter is evaluated in its kernel.
        elif op.startswith("neura.kernel"):
            values = [env[k] for k in clause(op, "inputs")]
            args = block_args(body)
            require(len(args) == len(values), 'len(args) == len(values)')
            attrs = [constant_attrs(n["line"]) for n in body if " = neura.counter " in n["line"]]
            require(len({a["counter_id"] for a in attrs}) == len(attrs), 'len({a["counter_id"] for a in attrs}) == len(attrs)')
            for indices in itertools.product(*(range(a["lower_bound"], a["upper_bound"], a["step"]) for a in attrs)):
                local = dict(env, **dict(zip(args, values)))
                execute(body, local, dict(zip([a["counter_id"] for a in attrs], indices)))
        elif op.startswith("neura.counter"):
            env[result_names[0]] = counters[constant_attrs(op)["counter_id"]]
        elif op.startswith("arith.constant"):
            env[result_names[0]] = int(re.search(r"arith.constant (-?\d+)", op)[1])
        elif op.startswith(("arith.addi", "arith.muli", "arith.divsi", "arith.subi")):
            a, b = [env[v] for v in re.findall(SSA, op)]
            if op.startswith("arith.addi"):
                value = a + b
            elif op.startswith("arith.muli"):
                value = a * b
            elif op.startswith("arith.subi"):
                value = a - b
            else:
                require(b != 0, 'b != 0')
                value = (abs(a) // abs(b)) * (-1 if (a < 0) != (b < 0) else 1)
            if op.endswith(": i32"):
                value = (value + 2**31) % 2**32 - 2**31
            env[result_names[0]] = value
        elif op.startswith(("memref.load", "affine.load")):
            match = re.search(r"(?:memref|affine)\.load (" + SSA + r")\[([^]]*)\]", op)
            indices = [env[v.strip()] if v.strip().startswith("%") else int(v.strip()) for v in match[2].split(",")]
            env[result_names[0]] = env[match[1]].load(indices)
        elif op.startswith("memref.store"):
            match = re.search(r"memref.store (" + SSA + r"), (" + SSA + r")\[([^]]*)\]", op)
            indices = [env[v.strip()] if v.strip().startswith("%") else int(v.strip()) for v in match[3].split(",")]
            env[match[2]].store(indices, env[match[1]])
        elif op.startswith("taskflow.yield"):
            return [env[k] for key in ["reads", "writes", "values"] for k in clause(op, key)]
        elif op in ["neura.yield", "return", "func.return"]:
            return []
        else:
            raise ValueError("Unsupported operation: " + line)
    return []


def run(path, seed):
    module = parse(path.read_text())[0]
    functions = [n for n in module["body"] if n["line"].startswith("func.func")]
    require(len(functions) == 1, 'len(functions) == 1')
    func = functions[0]
    args = re.findall(r"(%\w+): memref<([\dx]+)xi32>", func["line"])
    require(args, 'args')
    rng, env, buffers = random.Random(seed), {}, []
    for name, dims in args:
        shape = [int(v) for v in dims.split("x")]
        size = 1
        for d in shape:
            size *= d
        # Keep LLaMA's scalar denominator nonzero; all buffers are independently
        # initialized, including accumulators and externally visible scratch.
        values = [rng.randint(-2, 2) for _ in range(size)] if size > 1 else [3]
        buffer = Buffer(shape, values)
        env[name] = buffer
        buffers.append(buffer)
    execute(func["body"], env)
    return [b.values for b in buffers]


def compare(before, after, seeds=8):
    differences = []
    for seed in range(seeds):
        a, b = run(before, seed), run(after, seed)
        require(len(a) == len(b), 'len(a) == len(b)')
        for index, (x, y) in enumerate(zip(a, b)):
            if x != y:
                lane = next(i for i, pair in enumerate(zip(x, y)) if pair[0] != pair[1])
                differences.append(dict(seed=seed, argument=index, element=lane, before=x[lane], after=y[lane]))
    return dict(passed=not differences, seeds=seeds, differences=differences,
                scope="All function-argument buffers; distinct buffers, static task IR before dataflow lowering")


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("before", type=Path)
    p.add_argument("after", type=Path)
    p.add_argument("--seeds", type=int, default=8)
    p.add_argument("--output", type=Path)
    args = p.parse_args()
    result = compare(args.before, args.after, args.seeds)
    text = json.dumps(result, indent=2) + "\n"
    if args.output:
        args.output.write_text(text)
    print(text)
    raise SystemExit(0 if result["passed"] else 1)
