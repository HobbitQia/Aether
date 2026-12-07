module {
  func.func @harris(%arg0: memref<64x64xi32>, %arg1: memref<64x64xi32>, %arg2: memref<64x64xi32>, %arg3: memref<64x64xi32>, %arg4: memref<64x64xi32>, %arg5: memref<64x64xi32>, %arg6: memref<64x64xi32>, %arg7: memref<64x64xi32>, %arg8: memref<64x64xi32>, %arg9: memref<64x64xi32>) {
    %c2_i32 = arith.constant 2 : i32
    %c4_i32 = arith.constant 4 : i32
    %c16_i32 = arith.constant 16 : i32
    %dependency_read_out, %dependency_write_out = taskflow.task @Task_0 dependency_read_in(%arg0 : memref<64x64xi32>) dependency_write_in(%arg1 : memref<64x64xi32>) value_inputs(%c2_i32 : i32) [original_read_memrefs(%arg0 : memref<64x64xi32>), original_write_memrefs(%arg1 : memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>, i32) -> (memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>, %arg12: i32):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      neura.kernel inputs(%arg10, %arg12, %arg11 : memref<64x64xi32>, i32, memref<64x64xi32>) {
      ^bb0(%arg13: memref<64x64xi32>, %arg14: i32, %arg15: memref<64x64xi32>):
        %c1 = arith.constant 1 : index
        %c-1 = arith.constant -1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %4 = arith.addi %2, %c-1 : index
        %5 = arith.addi %3, %c-1 : index
        %6 = memref.load %arg13[%4, %5] : memref<64x64xi32>
        %7 = arith.addi %2, %c-1 : index
        %8 = memref.load %arg13[%7, %3] : memref<64x64xi32>
        %9 = arith.addi %2, %c-1 : index
        %10 = arith.addi %3, %c1 : index
        %11 = memref.load %arg13[%9, %10] : memref<64x64xi32>
        %12 = arith.addi %2, %c1 : index
        %13 = arith.addi %3, %c-1 : index
        %14 = memref.load %arg13[%12, %13] : memref<64x64xi32>
        %15 = arith.addi %2, %c1 : index
        %16 = memref.load %arg13[%15, %3] : memref<64x64xi32>
        %17 = arith.addi %2, %c1 : index
        %18 = arith.addi %3, %c1 : index
        %19 = memref.load %arg13[%17, %18] : memref<64x64xi32>
        %20 = arith.muli %8, %arg14 : i32
        %21 = arith.muli %16, %arg14 : i32
        %22 = arith.subi %11, %6 : i32
        %23 = arith.subi %19, %14 : i32
        %24 = arith.addi %22, %20 : i32
        %25 = arith.subi %24, %21 : i32
        %26 = arith.addi %25, %23 : i32
        memref.store %26, %arg15[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10 : memref<64x64xi32>) writes(%arg11 : memref<64x64xi32>)
    }
    %dependency_read_out_0, %dependency_write_out_1 = taskflow.task @Task_1 dependency_read_in(%dependency_read_out : memref<64x64xi32>) dependency_write_in(%arg2 : memref<64x64xi32>) value_inputs(%c2_i32 : i32) [original_read_memrefs(%arg0 : memref<64x64xi32>), original_write_memrefs(%arg2 : memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>, i32) -> (memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>, %arg12: i32):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      neura.kernel inputs(%arg10, %arg12, %arg11 : memref<64x64xi32>, i32, memref<64x64xi32>) {
      ^bb0(%arg13: memref<64x64xi32>, %arg14: i32, %arg15: memref<64x64xi32>):
        %c1 = arith.constant 1 : index
        %c-1 = arith.constant -1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %4 = arith.addi %2, %c-1 : index
        %5 = arith.addi %3, %c-1 : index
        %6 = memref.load %arg13[%4, %5] : memref<64x64xi32>
        %7 = arith.addi %2, %c-1 : index
        %8 = arith.addi %3, %c1 : index
        %9 = memref.load %arg13[%7, %8] : memref<64x64xi32>
        %10 = arith.addi %3, %c-1 : index
        %11 = memref.load %arg13[%2, %10] : memref<64x64xi32>
        %12 = arith.addi %3, %c1 : index
        %13 = memref.load %arg13[%2, %12] : memref<64x64xi32>
        %14 = arith.addi %2, %c1 : index
        %15 = arith.addi %3, %c-1 : index
        %16 = memref.load %arg13[%14, %15] : memref<64x64xi32>
        %17 = arith.addi %2, %c1 : index
        %18 = arith.addi %3, %c1 : index
        %19 = memref.load %arg13[%17, %18] : memref<64x64xi32>
        %20 = arith.muli %11, %arg14 : i32
        %21 = arith.muli %13, %arg14 : i32
        %22 = arith.subi %16, %6 : i32
        %23 = arith.subi %19, %9 : i32
        %24 = arith.addi %22, %20 : i32
        %25 = arith.subi %24, %21 : i32
        %26 = arith.addi %25, %23 : i32
        memref.store %26, %arg15[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10 : memref<64x64xi32>) writes(%arg11 : memref<64x64xi32>)
    }
    %dependency_read_out_2, %dependency_write_out_3 = taskflow.task @Task_2 dependency_read_in(%dependency_write_out : memref<64x64xi32>) dependency_write_in(%arg3 : memref<64x64xi32>) [original_read_memrefs(%arg1 : memref<64x64xi32>), original_write_memrefs(%arg3 : memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>) -> (memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      neura.kernel inputs(%arg10, %arg11 : memref<64x64xi32>, memref<64x64xi32>) {
      ^bb0(%arg12: memref<64x64xi32>, %arg13: memref<64x64xi32>):
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %4 = memref.load %arg12[%2, %3] : memref<64x64xi32>
        %5 = arith.muli %4, %4 : i32
        memref.store %5, %arg13[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10 : memref<64x64xi32>) writes(%arg11 : memref<64x64xi32>)
    }
    %dependency_read_out_4, %dependency_write_out_5 = taskflow.task @Task_3 dependency_read_in(%dependency_write_out_1 : memref<64x64xi32>) dependency_write_in(%arg4 : memref<64x64xi32>) [original_read_memrefs(%arg2 : memref<64x64xi32>), original_write_memrefs(%arg4 : memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>) -> (memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      neura.kernel inputs(%arg10, %arg11 : memref<64x64xi32>, memref<64x64xi32>) {
      ^bb0(%arg12: memref<64x64xi32>, %arg13: memref<64x64xi32>):
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %4 = memref.load %arg12[%2, %3] : memref<64x64xi32>
        %5 = arith.muli %4, %4 : i32
        memref.store %5, %arg13[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10 : memref<64x64xi32>) writes(%arg11 : memref<64x64xi32>)
    }
    %dependency_read_out_6:2, %dependency_write_out_7 = taskflow.task @Task_4 dependency_read_in(%dependency_write_out, %dependency_write_out_1 : memref<64x64xi32>, memref<64x64xi32>) dependency_write_in(%arg5 : memref<64x64xi32>) [original_read_memrefs(%arg1, %arg2 : memref<64x64xi32>, memref<64x64xi32>), original_write_memrefs(%arg5 : memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) -> (memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>, %arg12: memref<64x64xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      neura.kernel inputs(%arg10, %arg11, %arg12 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) {
      ^bb0(%arg13: memref<64x64xi32>, %arg14: memref<64x64xi32>, %arg15: memref<64x64xi32>):
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %4 = memref.load %arg13[%2, %3] : memref<64x64xi32>
        %5 = memref.load %arg14[%2, %3] : memref<64x64xi32>
        %6 = arith.muli %4, %5 : i32
        memref.store %6, %arg15[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10, %arg11 : memref<64x64xi32>, memref<64x64xi32>) writes(%arg12 : memref<64x64xi32>)
    }
    %dependency_read_out_8, %dependency_write_out_9 = taskflow.task @Task_5 dependency_read_in(%dependency_write_out_3 : memref<64x64xi32>) dependency_write_in(%arg6 : memref<64x64xi32>) value_inputs(%c4_i32, %c2_i32, %c16_i32 : i32, i32, i32) [original_read_memrefs(%arg3 : memref<64x64xi32>), original_write_memrefs(%arg6 : memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>, i32, i32, i32) -> (memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>, %arg12: i32, %arg13: i32, %arg14: i32):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      neura.kernel inputs(%arg10, %arg12, %arg13, %arg14, %arg11 : memref<64x64xi32>, i32, i32, i32, memref<64x64xi32>) {
      ^bb0(%arg15: memref<64x64xi32>, %arg16: i32, %arg17: i32, %arg18: i32, %arg19: memref<64x64xi32>):
        %c1 = arith.constant 1 : index
        %c-1 = arith.constant -1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %4 = arith.addi %2, %c-1 : index
        %5 = arith.addi %3, %c-1 : index
        %6 = memref.load %arg15[%4, %5] : memref<64x64xi32>
        %7 = arith.addi %2, %c-1 : index
        %8 = memref.load %arg15[%7, %3] : memref<64x64xi32>
        %9 = arith.addi %2, %c-1 : index
        %10 = arith.addi %3, %c1 : index
        %11 = memref.load %arg15[%9, %10] : memref<64x64xi32>
        %12 = arith.addi %3, %c-1 : index
        %13 = memref.load %arg15[%2, %12] : memref<64x64xi32>
        %14 = memref.load %arg15[%2, %3] : memref<64x64xi32>
        %15 = arith.addi %3, %c1 : index
        %16 = memref.load %arg15[%2, %15] : memref<64x64xi32>
        %17 = arith.addi %2, %c1 : index
        %18 = arith.addi %3, %c-1 : index
        %19 = memref.load %arg15[%17, %18] : memref<64x64xi32>
        %20 = arith.addi %2, %c1 : index
        %21 = memref.load %arg15[%20, %3] : memref<64x64xi32>
        %22 = arith.addi %2, %c1 : index
        %23 = arith.addi %3, %c1 : index
        %24 = memref.load %arg15[%22, %23] : memref<64x64xi32>
        %25 = arith.muli %14, %arg16 : i32
        %26 = arith.muli %8, %arg17 : i32
        %27 = arith.muli %13, %arg17 : i32
        %28 = arith.muli %16, %arg17 : i32
        %29 = arith.muli %21, %arg17 : i32
        %30 = arith.addi %6, %26 : i32
        %31 = arith.addi %30, %11 : i32
        %32 = arith.addi %31, %27 : i32
        %33 = arith.addi %32, %25 : i32
        %34 = arith.addi %33, %28 : i32
        %35 = arith.addi %34, %19 : i32
        %36 = arith.addi %35, %29 : i32
        %37 = arith.addi %36, %24 : i32
        %38 = arith.divsi %37, %arg18 : i32
        memref.store %38, %arg19[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10 : memref<64x64xi32>) writes(%arg11 : memref<64x64xi32>)
    }
    %dependency_read_out_10, %dependency_write_out_11 = taskflow.task @Task_6 dependency_read_in(%dependency_write_out_5 : memref<64x64xi32>) dependency_write_in(%arg7 : memref<64x64xi32>) value_inputs(%c4_i32, %c2_i32, %c16_i32 : i32, i32, i32) [original_read_memrefs(%arg4 : memref<64x64xi32>), original_write_memrefs(%arg7 : memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>, i32, i32, i32) -> (memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>, %arg12: i32, %arg13: i32, %arg14: i32):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      neura.kernel inputs(%arg10, %arg12, %arg13, %arg14, %arg11 : memref<64x64xi32>, i32, i32, i32, memref<64x64xi32>) {
      ^bb0(%arg15: memref<64x64xi32>, %arg16: i32, %arg17: i32, %arg18: i32, %arg19: memref<64x64xi32>):
        %c1 = arith.constant 1 : index
        %c-1 = arith.constant -1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %4 = arith.addi %2, %c-1 : index
        %5 = arith.addi %3, %c-1 : index
        %6 = memref.load %arg15[%4, %5] : memref<64x64xi32>
        %7 = arith.addi %2, %c-1 : index
        %8 = memref.load %arg15[%7, %3] : memref<64x64xi32>
        %9 = arith.addi %2, %c-1 : index
        %10 = arith.addi %3, %c1 : index
        %11 = memref.load %arg15[%9, %10] : memref<64x64xi32>
        %12 = arith.addi %3, %c-1 : index
        %13 = memref.load %arg15[%2, %12] : memref<64x64xi32>
        %14 = memref.load %arg15[%2, %3] : memref<64x64xi32>
        %15 = arith.addi %3, %c1 : index
        %16 = memref.load %arg15[%2, %15] : memref<64x64xi32>
        %17 = arith.addi %2, %c1 : index
        %18 = arith.addi %3, %c-1 : index
        %19 = memref.load %arg15[%17, %18] : memref<64x64xi32>
        %20 = arith.addi %2, %c1 : index
        %21 = memref.load %arg15[%20, %3] : memref<64x64xi32>
        %22 = arith.addi %2, %c1 : index
        %23 = arith.addi %3, %c1 : index
        %24 = memref.load %arg15[%22, %23] : memref<64x64xi32>
        %25 = arith.muli %14, %arg16 : i32
        %26 = arith.muli %8, %arg17 : i32
        %27 = arith.muli %13, %arg17 : i32
        %28 = arith.muli %16, %arg17 : i32
        %29 = arith.muli %21, %arg17 : i32
        %30 = arith.addi %6, %26 : i32
        %31 = arith.addi %30, %11 : i32
        %32 = arith.addi %31, %27 : i32
        %33 = arith.addi %32, %25 : i32
        %34 = arith.addi %33, %28 : i32
        %35 = arith.addi %34, %19 : i32
        %36 = arith.addi %35, %29 : i32
        %37 = arith.addi %36, %24 : i32
        %38 = arith.divsi %37, %arg18 : i32
        memref.store %38, %arg19[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10 : memref<64x64xi32>) writes(%arg11 : memref<64x64xi32>)
    }
    %dependency_read_out_12, %dependency_write_out_13 = taskflow.task @Task_7 dependency_read_in(%dependency_write_out_7 : memref<64x64xi32>) dependency_write_in(%arg8 : memref<64x64xi32>) value_inputs(%c4_i32, %c2_i32, %c16_i32 : i32, i32, i32) [original_read_memrefs(%arg5 : memref<64x64xi32>), original_write_memrefs(%arg8 : memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>, i32, i32, i32) -> (memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>, %arg12: i32, %arg13: i32, %arg14: i32):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      neura.kernel inputs(%arg10, %arg12, %arg13, %arg14, %arg11 : memref<64x64xi32>, i32, i32, i32, memref<64x64xi32>) {
      ^bb0(%arg15: memref<64x64xi32>, %arg16: i32, %arg17: i32, %arg18: i32, %arg19: memref<64x64xi32>):
        %c1 = arith.constant 1 : index
        %c-1 = arith.constant -1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %4 = arith.addi %2, %c-1 : index
        %5 = arith.addi %3, %c-1 : index
        %6 = memref.load %arg15[%4, %5] : memref<64x64xi32>
        %7 = arith.addi %2, %c-1 : index
        %8 = memref.load %arg15[%7, %3] : memref<64x64xi32>
        %9 = arith.addi %2, %c-1 : index
        %10 = arith.addi %3, %c1 : index
        %11 = memref.load %arg15[%9, %10] : memref<64x64xi32>
        %12 = arith.addi %3, %c-1 : index
        %13 = memref.load %arg15[%2, %12] : memref<64x64xi32>
        %14 = memref.load %arg15[%2, %3] : memref<64x64xi32>
        %15 = arith.addi %3, %c1 : index
        %16 = memref.load %arg15[%2, %15] : memref<64x64xi32>
        %17 = arith.addi %2, %c1 : index
        %18 = arith.addi %3, %c-1 : index
        %19 = memref.load %arg15[%17, %18] : memref<64x64xi32>
        %20 = arith.addi %2, %c1 : index
        %21 = memref.load %arg15[%20, %3] : memref<64x64xi32>
        %22 = arith.addi %2, %c1 : index
        %23 = arith.addi %3, %c1 : index
        %24 = memref.load %arg15[%22, %23] : memref<64x64xi32>
        %25 = arith.muli %14, %arg16 : i32
        %26 = arith.muli %8, %arg17 : i32
        %27 = arith.muli %13, %arg17 : i32
        %28 = arith.muli %16, %arg17 : i32
        %29 = arith.muli %21, %arg17 : i32
        %30 = arith.addi %6, %26 : i32
        %31 = arith.addi %30, %11 : i32
        %32 = arith.addi %31, %27 : i32
        %33 = arith.addi %32, %25 : i32
        %34 = arith.addi %33, %28 : i32
        %35 = arith.addi %34, %19 : i32
        %36 = arith.addi %35, %29 : i32
        %37 = arith.addi %36, %24 : i32
        %38 = arith.divsi %37, %arg18 : i32
        memref.store %38, %arg19[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10 : memref<64x64xi32>) writes(%arg11 : memref<64x64xi32>)
    }
    %dependency_read_out_14:3, %dependency_write_out_15 = taskflow.task @Task_8 dependency_read_in(%dependency_write_out_9, %dependency_write_out_11, %dependency_write_out_13 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) dependency_write_in(%arg9 : memref<64x64xi32>) value_inputs(%c4_i32 : i32) [original_read_memrefs(%arg6, %arg7, %arg8 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>), original_write_memrefs(%arg9 : memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, i32) -> (memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>, %arg12: memref<64x64xi32>, %arg13: memref<64x64xi32>, %arg14: i32):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      neura.kernel inputs(%arg10, %arg11, %arg12, %arg14, %arg13 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, i32, memref<64x64xi32>) {
      ^bb0(%arg15: memref<64x64xi32>, %arg16: memref<64x64xi32>, %arg17: memref<64x64xi32>, %arg18: i32, %arg19: memref<64x64xi32>):
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %4 = memref.load %arg15[%2, %3] : memref<64x64xi32>
        %5 = memref.load %arg16[%2, %3] : memref<64x64xi32>
        %6 = memref.load %arg17[%2, %3] : memref<64x64xi32>
        %7 = arith.muli %4, %5 : i32
        %8 = arith.muli %6, %6 : i32
        %9 = arith.subi %7, %8 : i32
        %10 = arith.addi %4, %5 : i32
        %11 = arith.muli %10, %10 : i32
        %12 = arith.muli %arg18, %11 : i32
        %13 = arith.subi %9, %12 : i32
        memref.store %13, %arg19[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10, %arg11, %arg12 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) writes(%arg13 : memref<64x64xi32>)
    }
    return
  }
}

