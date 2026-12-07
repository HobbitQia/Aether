module {
  func.func @lstm_cell(%arg0: memref<16xi32>, %arg1: memref<16xi32>, %arg2: memref<16x16xi32>, %arg3: memref<16x16xi32>, %arg4: memref<16x16xi32>, %arg5: memref<16x16xi32>, %arg6: memref<16x16xi32>, %arg7: memref<16x16xi32>, %arg8: memref<16x16xi32>, %arg9: memref<16x16xi32>, %arg10: memref<16xi32>, %arg11: memref<16xi32>, %arg12: memref<16xi32>, %arg13: memref<16xi32>, %arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: memref<16xi32>) {
    %dependency_read_out:3, %dependency_write_out = taskflow.task @Task_0 dependency_read_in(%arg10, %arg0, %arg2 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg10 : memref<16xi32>) [original_read_memrefs(%arg10, %arg0, %arg2 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg10 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg21: memref<16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg21[%2] : memref<16xi32>
        %5 = memref.load %arg22[%3] : memref<16xi32>
        %6 = memref.load %arg23[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg21[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg21[%2] : memref<16xi32>
        %11 = memref.load %arg22[%9] : memref<16xi32>
        %12 = memref.load %arg23[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg21[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg20 : memref<16xi32>)
    }
    %dependency_read_out_0:3, %dependency_write_out_1 = taskflow.task @Task_1 dependency_read_in(%arg11, %dependency_read_out#1, %arg3 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg11 : memref<16xi32>) [original_read_memrefs(%arg11, %arg0, %arg3 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg11 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg21: memref<16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg21[%2] : memref<16xi32>
        %5 = memref.load %arg22[%3] : memref<16xi32>
        %6 = memref.load %arg23[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg21[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg21[%2] : memref<16xi32>
        %11 = memref.load %arg22[%9] : memref<16xi32>
        %12 = memref.load %arg23[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg21[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg20 : memref<16xi32>)
    }
    %dependency_read_out_2:3, %dependency_write_out_3 = taskflow.task @Task_2 dependency_read_in(%arg12, %dependency_read_out#1, %arg4 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg12 : memref<16xi32>) [original_read_memrefs(%arg12, %arg0, %arg4 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg12 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg21: memref<16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg21[%2] : memref<16xi32>
        %5 = memref.load %arg22[%3] : memref<16xi32>
        %6 = memref.load %arg23[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg21[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg21[%2] : memref<16xi32>
        %11 = memref.load %arg22[%9] : memref<16xi32>
        %12 = memref.load %arg23[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg21[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg20 : memref<16xi32>)
    }
    %dependency_read_out_4:3, %dependency_write_out_5 = taskflow.task @Task_3 dependency_read_in(%arg13, %dependency_read_out#1, %arg5 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg13 : memref<16xi32>) [original_read_memrefs(%arg13, %arg0, %arg5 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg13 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg21: memref<16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg21[%2] : memref<16xi32>
        %5 = memref.load %arg22[%3] : memref<16xi32>
        %6 = memref.load %arg23[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg21[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg21[%2] : memref<16xi32>
        %11 = memref.load %arg22[%9] : memref<16xi32>
        %12 = memref.load %arg23[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg21[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg20 : memref<16xi32>)
    }
    %dependency_read_out_6:3, %dependency_write_out_7 = taskflow.task @Task_4 dependency_read_in(%dependency_write_out, %arg1, %arg6 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%dependency_write_out : memref<16xi32>) [original_read_memrefs(%arg10, %arg1, %arg6 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg10 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg21: memref<16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg21[%2] : memref<16xi32>
        %5 = memref.load %arg22[%3] : memref<16xi32>
        %6 = memref.load %arg23[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg21[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg21[%2] : memref<16xi32>
        %11 = memref.load %arg22[%9] : memref<16xi32>
        %12 = memref.load %arg23[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg21[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg20 : memref<16xi32>)
    }
    %dependency_read_out_8:3, %dependency_write_out_9 = taskflow.task @Task_5 dependency_read_in(%dependency_write_out_1, %dependency_read_out_6#1, %arg7 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%dependency_write_out_1 : memref<16xi32>) [original_read_memrefs(%arg11, %arg1, %arg7 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg11 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg21: memref<16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg21[%2] : memref<16xi32>
        %5 = memref.load %arg22[%3] : memref<16xi32>
        %6 = memref.load %arg23[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg21[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg21[%2] : memref<16xi32>
        %11 = memref.load %arg22[%9] : memref<16xi32>
        %12 = memref.load %arg23[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg21[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg20 : memref<16xi32>)
    }
    %dependency_read_out_10:3, %dependency_write_out_11 = taskflow.task @Task_6 dependency_read_in(%dependency_write_out_3, %dependency_read_out_6#1, %arg8 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%dependency_write_out_3 : memref<16xi32>) [original_read_memrefs(%arg12, %arg1, %arg8 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg12 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg21: memref<16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg21[%2] : memref<16xi32>
        %5 = memref.load %arg22[%3] : memref<16xi32>
        %6 = memref.load %arg23[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg21[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg21[%2] : memref<16xi32>
        %11 = memref.load %arg22[%9] : memref<16xi32>
        %12 = memref.load %arg23[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg21[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg20 : memref<16xi32>)
    }
    %dependency_read_out_12:3, %dependency_write_out_13 = taskflow.task @Task_7 dependency_read_in(%dependency_write_out_5, %dependency_read_out_6#1, %arg9 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%dependency_write_out_5 : memref<16xi32>) [original_read_memrefs(%arg13, %arg1, %arg9 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg13 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg21: memref<16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg21[%2] : memref<16xi32>
        %5 = memref.load %arg22[%3] : memref<16xi32>
        %6 = memref.load %arg23[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg21[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg21[%2] : memref<16xi32>
        %11 = memref.load %arg22[%9] : memref<16xi32>
        %12 = memref.load %arg23[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg21[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg20, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg20 : memref<16xi32>)
    }
    %dependency_read_out_14:4, %dependency_write_out_15 = taskflow.task @Task_8 dependency_read_in(%dependency_write_out_9, %arg14, %dependency_write_out_7, %dependency_write_out_13 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) dependency_write_in(%arg15 : memref<16xi32>) [original_read_memrefs(%arg11, %arg14, %arg10, %arg13 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>), original_write_memrefs(%arg15 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16xi32>, %arg20: memref<16xi32>, %arg21: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg17, %arg18, %arg19, %arg20, %arg21 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) {
      ^bb0(%arg22: memref<16xi32>, %arg23: memref<16xi32>, %arg24: memref<16xi32>, %arg25: memref<16xi32>, %arg26: memref<16xi32>):
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %1 = neura.counter {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
        %2 = memref.load %arg22[%1] : memref<16xi32>
        %3 = memref.load %arg23[%1] : memref<16xi32>
        %4 = arith.muli %2, %3 : i32
        %5 = memref.load %arg24[%1] : memref<16xi32>
        %6 = memref.load %arg25[%1] : memref<16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg26[%1] : memref<16xi32>
        %9 = arith.addi %1, %c1 : index
        %10 = memref.load %arg22[%9] : memref<16xi32>
        %11 = memref.load %arg23[%9] : memref<16xi32>
        %12 = arith.muli %10, %11 : i32
        %13 = memref.load %arg24[%9] : memref<16xi32>
        %14 = memref.load %arg25[%9] : memref<16xi32>
        %15 = arith.muli %13, %14 : i32
        %16 = arith.addi %12, %15 : i32
        memref.store %16, %arg26[%9] : memref<16xi32>
        %17 = arith.addi %1, %c2 : index
        %18 = memref.load %arg22[%17] : memref<16xi32>
        %19 = memref.load %arg23[%17] : memref<16xi32>
        %20 = arith.muli %18, %19 : i32
        %21 = memref.load %arg24[%17] : memref<16xi32>
        %22 = memref.load %arg25[%17] : memref<16xi32>
        %23 = arith.muli %21, %22 : i32
        %24 = arith.addi %20, %23 : i32
        memref.store %24, %arg26[%17] : memref<16xi32>
        %25 = arith.addi %1, %c3 : index
        %26 = memref.load %arg22[%25] : memref<16xi32>
        %27 = memref.load %arg23[%25] : memref<16xi32>
        %28 = arith.muli %26, %27 : i32
        %29 = memref.load %arg24[%25] : memref<16xi32>
        %30 = memref.load %arg25[%25] : memref<16xi32>
        %31 = arith.muli %29, %30 : i32
        %32 = arith.addi %28, %31 : i32
        memref.store %32, %arg26[%25] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg18, %arg19, %arg20 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) writes(%arg21 : memref<16xi32>)
    }
    %dependency_read_out_16:2, %dependency_write_out_17 = taskflow.task @Task_9 dependency_read_in(%dependency_write_out_11, %dependency_write_out_15 : memref<16xi32>, memref<16xi32>) dependency_write_in(%arg16 : memref<16xi32>) [original_read_memrefs(%arg12, %arg15 : memref<16xi32>, memref<16xi32>), original_write_memrefs(%arg16 : memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg17, %arg18, %arg19 : memref<16xi32>, memref<16xi32>, memref<16xi32>) {
      ^bb0(%arg20: memref<16xi32>, %arg21: memref<16xi32>, %arg22: memref<16xi32>):
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %1 = neura.counter {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
        %2 = memref.load %arg20[%1] : memref<16xi32>
        %3 = memref.load %arg21[%1] : memref<16xi32>
        %4 = arith.muli %3, %3 : i32
        %5 = arith.muli %2, %4 : i32
        memref.store %5, %arg22[%1] : memref<16xi32>
        %6 = arith.addi %1, %c1 : index
        %7 = memref.load %arg20[%6] : memref<16xi32>
        %8 = memref.load %arg21[%6] : memref<16xi32>
        %9 = arith.muli %8, %8 : i32
        %10 = arith.muli %7, %9 : i32
        memref.store %10, %arg22[%6] : memref<16xi32>
        %11 = arith.addi %1, %c2 : index
        %12 = memref.load %arg20[%11] : memref<16xi32>
        %13 = memref.load %arg21[%11] : memref<16xi32>
        %14 = arith.muli %13, %13 : i32
        %15 = arith.muli %12, %14 : i32
        memref.store %15, %arg22[%11] : memref<16xi32>
        %16 = arith.addi %1, %c3 : index
        %17 = memref.load %arg20[%16] : memref<16xi32>
        %18 = memref.load %arg21[%16] : memref<16xi32>
        %19 = arith.muli %18, %18 : i32
        %20 = arith.muli %17, %19 : i32
        memref.store %20, %arg22[%16] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg18 : memref<16xi32>, memref<16xi32>) writes(%arg19 : memref<16xi32>)
    }
    return
  }
}

