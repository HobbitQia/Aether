module {
  func.func @llama_attention_ffn(%arg0: memref<16xi32>, %arg1: memref<16x16xi32>, %arg2: memref<16xi32>, %arg3: memref<16xi32>, %arg4: memref<1xi32>, %arg5: memref<16x16xi32>, %arg6: memref<16xi32>, %arg7: memref<16x16xi32>, %arg8: memref<16xi32>, %arg9: memref<16x16xi32>, %arg10: memref<16xi32>, %arg11: memref<16xi32>, %arg12: memref<16x16xi32>, %arg13: memref<16xi32>) {
    %c1_i32 = arith.constant 1 : i32
    %dependency_read_out:3, %dependency_write_out = taskflow.task @Task_0 dependency_read_in(%arg2, %arg0, %arg1 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg2 : memref<16xi32>) [original_read_memrefs(%arg2, %arg0, %arg1 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg2 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: memref<16x16xi32>, %arg17: memref<16xi32>):
      %1 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %2 = taskflow.counter parent(%1 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg18: memref<16xi32>, %arg19: memref<16xi32>, %arg20: memref<16x16xi32>):
        %c7 = arith.constant 7 : index
        %c6 = arith.constant 6 : index
        %c5 = arith.constant 5 : index
        %c4 = arith.constant 4 : index
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %3 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %4 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 16 : index} : index
        %5 = memref.load %arg18[%3] : memref<16xi32>
        %6 = memref.load %arg19[%4] : memref<16xi32>
        %7 = memref.load %arg20[%3, %4] : memref<16x16xi32>
        %8 = arith.muli %6, %7 : i32
        %9 = arith.addi %5, %8 : i32
        memref.store %9, %arg18[%3] : memref<16xi32>
        %10 = arith.addi %4, %c1 : index
        %11 = memref.load %arg18[%3] : memref<16xi32>
        %12 = memref.load %arg19[%10] : memref<16xi32>
        %13 = memref.load %arg20[%3, %10] : memref<16x16xi32>
        %14 = arith.muli %12, %13 : i32
        %15 = arith.addi %11, %14 : i32
        memref.store %15, %arg18[%3] : memref<16xi32>
        %16 = arith.addi %4, %c2 : index
        %17 = memref.load %arg18[%3] : memref<16xi32>
        %18 = memref.load %arg19[%16] : memref<16xi32>
        %19 = memref.load %arg20[%3, %16] : memref<16x16xi32>
        %20 = arith.muli %18, %19 : i32
        %21 = arith.addi %17, %20 : i32
        memref.store %21, %arg18[%3] : memref<16xi32>
        %22 = arith.addi %4, %c3 : index
        %23 = memref.load %arg18[%3] : memref<16xi32>
        %24 = memref.load %arg19[%22] : memref<16xi32>
        %25 = memref.load %arg20[%3, %22] : memref<16x16xi32>
        %26 = arith.muli %24, %25 : i32
        %27 = arith.addi %23, %26 : i32
        memref.store %27, %arg18[%3] : memref<16xi32>
        %28 = arith.addi %4, %c4 : index
        %29 = memref.load %arg18[%3] : memref<16xi32>
        %30 = memref.load %arg19[%28] : memref<16xi32>
        %31 = memref.load %arg20[%3, %28] : memref<16x16xi32>
        %32 = arith.muli %30, %31 : i32
        %33 = arith.addi %29, %32 : i32
        memref.store %33, %arg18[%3] : memref<16xi32>
        %34 = arith.addi %4, %c5 : index
        %35 = memref.load %arg18[%3] : memref<16xi32>
        %36 = memref.load %arg19[%34] : memref<16xi32>
        %37 = memref.load %arg20[%3, %34] : memref<16x16xi32>
        %38 = arith.muli %36, %37 : i32
        %39 = arith.addi %35, %38 : i32
        memref.store %39, %arg18[%3] : memref<16xi32>
        %40 = arith.addi %4, %c6 : index
        %41 = memref.load %arg18[%3] : memref<16xi32>
        %42 = memref.load %arg19[%40] : memref<16xi32>
        %43 = memref.load %arg20[%3, %40] : memref<16x16xi32>
        %44 = arith.muli %42, %43 : i32
        %45 = arith.addi %41, %44 : i32
        memref.store %45, %arg18[%3] : memref<16xi32>
        %46 = arith.addi %4, %c7 : index
        %47 = memref.load %arg18[%3] : memref<16xi32>
        %48 = memref.load %arg19[%46] : memref<16xi32>
        %49 = memref.load %arg20[%3, %46] : memref<16x16xi32>
        %50 = arith.muli %48, %49 : i32
        %51 = arith.addi %47, %50 : i32
        memref.store %51, %arg18[%3] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg17 : memref<16xi32>)
    }
    %dependency_read_out_0, %dependency_write_out_1 = taskflow.task @Task_1 dependency_read_in(%dependency_write_out : memref<16xi32>) dependency_write_in(%arg3 : memref<16xi32>) value_inputs(%c1_i32 : i32) [original_read_memrefs(%arg2 : memref<16xi32>), original_write_memrefs(%arg3 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, i32) -> (memref<16xi32>, memref<16xi32>) {
    ^bb0(%arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: i32):
      %1 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg14, %arg16, %arg15 : memref<16xi32>, i32, memref<16xi32>) {
      ^bb0(%arg17: memref<16xi32>, %arg18: i32, %arg19: memref<16xi32>):
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
        %3 = memref.load %arg17[%2] : memref<16xi32>
        %4 = arith.muli %3, %3 : i32
        %5 = arith.addi %4, %arg18 : i32
        memref.store %5, %arg19[%2] : memref<16xi32>
        %6 = arith.addi %2, %c1 : index
        %7 = memref.load %arg17[%6] : memref<16xi32>
        %8 = arith.muli %7, %7 : i32
        %9 = arith.addi %8, %arg18 : i32
        memref.store %9, %arg19[%6] : memref<16xi32>
        %10 = arith.addi %2, %c2 : index
        %11 = memref.load %arg17[%10] : memref<16xi32>
        %12 = arith.muli %11, %11 : i32
        %13 = arith.addi %12, %arg18 : i32
        memref.store %13, %arg19[%10] : memref<16xi32>
        %14 = arith.addi %2, %c3 : index
        %15 = memref.load %arg17[%14] : memref<16xi32>
        %16 = arith.muli %15, %15 : i32
        %17 = arith.addi %16, %arg18 : i32
        memref.store %17, %arg19[%14] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg14 : memref<16xi32>) writes(%arg15 : memref<16xi32>)
    }
    %0 = affine.load %arg4[0] : memref<1xi32>
    %dependency_read_out_2, %dependency_write_out_3 = taskflow.task @Task_2 dependency_read_in(%dependency_write_out_1 : memref<16xi32>) dependency_write_in(%dependency_write_out_1 : memref<16xi32>) value_inputs(%0 : i32) [original_read_memrefs(%arg3 : memref<16xi32>), original_write_memrefs(%arg3 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, i32) -> (memref<16xi32>, memref<16xi32>) {
    ^bb0(%arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: i32):
      %1 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg15, %arg16 : memref<16xi32>, i32) {
      ^bb0(%arg17: memref<16xi32>, %arg18: i32):
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
        %3 = memref.load %arg17[%2] : memref<16xi32>
        %4 = arith.divsi %3, %arg18 : i32
        memref.store %4, %arg17[%2] : memref<16xi32>
        %5 = arith.addi %2, %c1 : index
        %6 = memref.load %arg17[%5] : memref<16xi32>
        %7 = arith.divsi %6, %arg18 : i32
        memref.store %7, %arg17[%5] : memref<16xi32>
        %8 = arith.addi %2, %c2 : index
        %9 = memref.load %arg17[%8] : memref<16xi32>
        %10 = arith.divsi %9, %arg18 : i32
        memref.store %10, %arg17[%8] : memref<16xi32>
        %11 = arith.addi %2, %c3 : index
        %12 = memref.load %arg17[%11] : memref<16xi32>
        %13 = arith.divsi %12, %arg18 : i32
        memref.store %13, %arg17[%11] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg15 : memref<16xi32>) writes(%arg15 : memref<16xi32>)
    }
    %dependency_read_out_4:3, %dependency_write_out_5 = taskflow.task @Task_3 dependency_read_in(%arg6, %dependency_write_out_3, %arg5 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg6 : memref<16xi32>) [original_read_memrefs(%arg6, %arg3, %arg5 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg6 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: memref<16x16xi32>, %arg17: memref<16xi32>):
      %1 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %2 = taskflow.counter parent(%1 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg18: memref<16xi32>, %arg19: memref<16xi32>, %arg20: memref<16x16xi32>):
        %c7 = arith.constant 7 : index
        %c6 = arith.constant 6 : index
        %c5 = arith.constant 5 : index
        %c4 = arith.constant 4 : index
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %3 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %4 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 16 : index} : index
        %5 = memref.load %arg18[%3] : memref<16xi32>
        %6 = memref.load %arg19[%4] : memref<16xi32>
        %7 = memref.load %arg20[%4, %3] : memref<16x16xi32>
        %8 = arith.muli %6, %7 : i32
        %9 = arith.addi %5, %8 : i32
        memref.store %9, %arg18[%3] : memref<16xi32>
        %10 = arith.addi %4, %c1 : index
        %11 = memref.load %arg18[%3] : memref<16xi32>
        %12 = memref.load %arg19[%10] : memref<16xi32>
        %13 = memref.load %arg20[%10, %3] : memref<16x16xi32>
        %14 = arith.muli %12, %13 : i32
        %15 = arith.addi %11, %14 : i32
        memref.store %15, %arg18[%3] : memref<16xi32>
        %16 = arith.addi %4, %c2 : index
        %17 = memref.load %arg18[%3] : memref<16xi32>
        %18 = memref.load %arg19[%16] : memref<16xi32>
        %19 = memref.load %arg20[%16, %3] : memref<16x16xi32>
        %20 = arith.muli %18, %19 : i32
        %21 = arith.addi %17, %20 : i32
        memref.store %21, %arg18[%3] : memref<16xi32>
        %22 = arith.addi %4, %c3 : index
        %23 = memref.load %arg18[%3] : memref<16xi32>
        %24 = memref.load %arg19[%22] : memref<16xi32>
        %25 = memref.load %arg20[%22, %3] : memref<16x16xi32>
        %26 = arith.muli %24, %25 : i32
        %27 = arith.addi %23, %26 : i32
        memref.store %27, %arg18[%3] : memref<16xi32>
        %28 = arith.addi %4, %c4 : index
        %29 = memref.load %arg18[%3] : memref<16xi32>
        %30 = memref.load %arg19[%28] : memref<16xi32>
        %31 = memref.load %arg20[%28, %3] : memref<16x16xi32>
        %32 = arith.muli %30, %31 : i32
        %33 = arith.addi %29, %32 : i32
        memref.store %33, %arg18[%3] : memref<16xi32>
        %34 = arith.addi %4, %c5 : index
        %35 = memref.load %arg18[%3] : memref<16xi32>
        %36 = memref.load %arg19[%34] : memref<16xi32>
        %37 = memref.load %arg20[%34, %3] : memref<16x16xi32>
        %38 = arith.muli %36, %37 : i32
        %39 = arith.addi %35, %38 : i32
        memref.store %39, %arg18[%3] : memref<16xi32>
        %40 = arith.addi %4, %c6 : index
        %41 = memref.load %arg18[%3] : memref<16xi32>
        %42 = memref.load %arg19[%40] : memref<16xi32>
        %43 = memref.load %arg20[%40, %3] : memref<16x16xi32>
        %44 = arith.muli %42, %43 : i32
        %45 = arith.addi %41, %44 : i32
        memref.store %45, %arg18[%3] : memref<16xi32>
        %46 = arith.addi %4, %c7 : index
        %47 = memref.load %arg18[%3] : memref<16xi32>
        %48 = memref.load %arg19[%46] : memref<16xi32>
        %49 = memref.load %arg20[%46, %3] : memref<16x16xi32>
        %50 = arith.muli %48, %49 : i32
        %51 = arith.addi %47, %50 : i32
        memref.store %51, %arg18[%3] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg17 : memref<16xi32>)
    }
    %dependency_read_out_6:3, %dependency_write_out_7 = taskflow.task @Task_4 dependency_read_in(%arg8, %dependency_write_out_5, %arg7 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg8 : memref<16xi32>) [original_read_memrefs(%arg8, %arg6, %arg7 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg8 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: memref<16x16xi32>, %arg17: memref<16xi32>):
      %1 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %2 = taskflow.counter parent(%1 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg18: memref<16xi32>, %arg19: memref<16xi32>, %arg20: memref<16x16xi32>):
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %3 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %4 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
        %5 = memref.load %arg18[%3] : memref<16xi32>
        %6 = memref.load %arg19[%4] : memref<16xi32>
        %7 = memref.load %arg20[%3, %4] : memref<16x16xi32>
        %8 = arith.muli %6, %7 : i32
        %9 = arith.addi %5, %8 : i32
        memref.store %9, %arg18[%3] : memref<16xi32>
        %10 = arith.addi %4, %c1 : index
        %11 = memref.load %arg18[%3] : memref<16xi32>
        %12 = memref.load %arg19[%10] : memref<16xi32>
        %13 = memref.load %arg20[%3, %10] : memref<16x16xi32>
        %14 = arith.muli %12, %13 : i32
        %15 = arith.addi %11, %14 : i32
        memref.store %15, %arg18[%3] : memref<16xi32>
        %16 = arith.addi %4, %c2 : index
        %17 = memref.load %arg18[%3] : memref<16xi32>
        %18 = memref.load %arg19[%16] : memref<16xi32>
        %19 = memref.load %arg20[%3, %16] : memref<16x16xi32>
        %20 = arith.muli %18, %19 : i32
        %21 = arith.addi %17, %20 : i32
        memref.store %21, %arg18[%3] : memref<16xi32>
        %22 = arith.addi %4, %c3 : index
        %23 = memref.load %arg18[%3] : memref<16xi32>
        %24 = memref.load %arg19[%22] : memref<16xi32>
        %25 = memref.load %arg20[%3, %22] : memref<16x16xi32>
        %26 = arith.muli %24, %25 : i32
        %27 = arith.addi %23, %26 : i32
        memref.store %27, %arg18[%3] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg17 : memref<16xi32>)
    }
    %dependency_read_out_8:3, %dependency_write_out_9 = taskflow.task @Task_5 dependency_read_in(%arg10, %dependency_write_out_5, %arg9 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg10 : memref<16xi32>) [original_read_memrefs(%arg10, %arg6, %arg9 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg10 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: memref<16x16xi32>, %arg17: memref<16xi32>):
      %1 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %2 = taskflow.counter parent(%1 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg18: memref<16xi32>, %arg19: memref<16xi32>, %arg20: memref<16x16xi32>):
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %3 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %4 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
        %5 = memref.load %arg18[%3] : memref<16xi32>
        %6 = memref.load %arg19[%4] : memref<16xi32>
        %7 = memref.load %arg20[%3, %4] : memref<16x16xi32>
        %8 = arith.muli %6, %7 : i32
        %9 = arith.addi %5, %8 : i32
        memref.store %9, %arg18[%3] : memref<16xi32>
        %10 = arith.addi %4, %c1 : index
        %11 = memref.load %arg18[%3] : memref<16xi32>
        %12 = memref.load %arg19[%10] : memref<16xi32>
        %13 = memref.load %arg20[%3, %10] : memref<16x16xi32>
        %14 = arith.muli %12, %13 : i32
        %15 = arith.addi %11, %14 : i32
        memref.store %15, %arg18[%3] : memref<16xi32>
        %16 = arith.addi %4, %c2 : index
        %17 = memref.load %arg18[%3] : memref<16xi32>
        %18 = memref.load %arg19[%16] : memref<16xi32>
        %19 = memref.load %arg20[%3, %16] : memref<16x16xi32>
        %20 = arith.muli %18, %19 : i32
        %21 = arith.addi %17, %20 : i32
        memref.store %21, %arg18[%3] : memref<16xi32>
        %22 = arith.addi %4, %c3 : index
        %23 = memref.load %arg18[%3] : memref<16xi32>
        %24 = memref.load %arg19[%22] : memref<16xi32>
        %25 = memref.load %arg20[%3, %22] : memref<16x16xi32>
        %26 = arith.muli %24, %25 : i32
        %27 = arith.addi %23, %26 : i32
        memref.store %27, %arg18[%3] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg17 : memref<16xi32>)
    }
    %dependency_read_out_10:2, %dependency_write_out_11 = taskflow.task @Task_6 dependency_read_in(%dependency_write_out_7, %dependency_write_out_9 : memref<16xi32>, memref<16xi32>) dependency_write_in(%arg11 : memref<16xi32>) [original_read_memrefs(%arg8, %arg10 : memref<16xi32>, memref<16xi32>), original_write_memrefs(%arg11 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16xi32>) {
    ^bb0(%arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: memref<16xi32>):
      %1 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg14, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16xi32>) {
      ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16xi32>):
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = memref.load %arg17[%2] : memref<16xi32>
        %4 = memref.load %arg18[%2] : memref<16xi32>
        %5 = arith.muli %3, %4 : i32
        memref.store %5, %arg19[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg14, %arg15 : memref<16xi32>, memref<16xi32>) writes(%arg16 : memref<16xi32>)
    }
    %dependency_read_out_12:3, %dependency_write_out_13 = taskflow.task @Task_7 dependency_read_in(%arg13, %dependency_write_out_11, %arg12 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg13 : memref<16xi32>) [original_read_memrefs(%arg13, %arg11, %arg12 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg13 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: memref<16x16xi32>, %arg17: memref<16xi32>):
      %1 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %2 = taskflow.counter parent(%1 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg18: memref<16xi32>, %arg19: memref<16xi32>, %arg20: memref<16x16xi32>):
        %c7 = arith.constant 7 : index
        %c6 = arith.constant 6 : index
        %c5 = arith.constant 5 : index
        %c4 = arith.constant 4 : index
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %3 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %4 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 16 : index} : index
        %5 = memref.load %arg18[%3] : memref<16xi32>
        %6 = memref.load %arg19[%4] : memref<16xi32>
        %7 = memref.load %arg20[%3, %4] : memref<16x16xi32>
        %8 = arith.muli %6, %7 : i32
        %9 = arith.addi %5, %8 : i32
        memref.store %9, %arg18[%3] : memref<16xi32>
        %10 = arith.addi %4, %c1 : index
        %11 = memref.load %arg18[%3] : memref<16xi32>
        %12 = memref.load %arg19[%10] : memref<16xi32>
        %13 = memref.load %arg20[%3, %10] : memref<16x16xi32>
        %14 = arith.muli %12, %13 : i32
        %15 = arith.addi %11, %14 : i32
        memref.store %15, %arg18[%3] : memref<16xi32>
        %16 = arith.addi %4, %c2 : index
        %17 = memref.load %arg18[%3] : memref<16xi32>
        %18 = memref.load %arg19[%16] : memref<16xi32>
        %19 = memref.load %arg20[%3, %16] : memref<16x16xi32>
        %20 = arith.muli %18, %19 : i32
        %21 = arith.addi %17, %20 : i32
        memref.store %21, %arg18[%3] : memref<16xi32>
        %22 = arith.addi %4, %c3 : index
        %23 = memref.load %arg18[%3] : memref<16xi32>
        %24 = memref.load %arg19[%22] : memref<16xi32>
        %25 = memref.load %arg20[%3, %22] : memref<16x16xi32>
        %26 = arith.muli %24, %25 : i32
        %27 = arith.addi %23, %26 : i32
        memref.store %27, %arg18[%3] : memref<16xi32>
        %28 = arith.addi %4, %c4 : index
        %29 = memref.load %arg18[%3] : memref<16xi32>
        %30 = memref.load %arg19[%28] : memref<16xi32>
        %31 = memref.load %arg20[%3, %28] : memref<16x16xi32>
        %32 = arith.muli %30, %31 : i32
        %33 = arith.addi %29, %32 : i32
        memref.store %33, %arg18[%3] : memref<16xi32>
        %34 = arith.addi %4, %c5 : index
        %35 = memref.load %arg18[%3] : memref<16xi32>
        %36 = memref.load %arg19[%34] : memref<16xi32>
        %37 = memref.load %arg20[%3, %34] : memref<16x16xi32>
        %38 = arith.muli %36, %37 : i32
        %39 = arith.addi %35, %38 : i32
        memref.store %39, %arg18[%3] : memref<16xi32>
        %40 = arith.addi %4, %c6 : index
        %41 = memref.load %arg18[%3] : memref<16xi32>
        %42 = memref.load %arg19[%40] : memref<16xi32>
        %43 = memref.load %arg20[%3, %40] : memref<16x16xi32>
        %44 = arith.muli %42, %43 : i32
        %45 = arith.addi %41, %44 : i32
        memref.store %45, %arg18[%3] : memref<16xi32>
        %46 = arith.addi %4, %c7 : index
        %47 = memref.load %arg18[%3] : memref<16xi32>
        %48 = memref.load %arg19[%46] : memref<16xi32>
        %49 = memref.load %arg20[%3, %46] : memref<16x16xi32>
        %50 = arith.muli %48, %49 : i32
        %51 = arith.addi %47, %50 : i32
        memref.store %51, %arg18[%3] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg15, %arg16 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg17 : memref<16xi32>)
    }
    return
  }
}

