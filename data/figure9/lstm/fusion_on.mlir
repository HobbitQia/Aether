module {
  func.func @lstm_cell(%arg0: memref<16xi32>, %arg1: memref<16xi32>, %arg2: memref<16x16xi32>, %arg3: memref<16x16xi32>, %arg4: memref<16x16xi32>, %arg5: memref<16x16xi32>, %arg6: memref<16x16xi32>, %arg7: memref<16x16xi32>, %arg8: memref<16x16xi32>, %arg9: memref<16x16xi32>, %arg10: memref<16xi32>, %arg11: memref<16xi32>, %arg12: memref<16xi32>, %arg13: memref<16xi32>, %arg14: memref<16xi32>, %arg15: memref<16xi32>, %arg16: memref<16xi32>) {
    %dependency_read_out:9, %dependency_write_out:4 = taskflow.task @fused_sibling dependency_read_in(%arg10, %arg0, %arg2, %arg11, %arg3, %arg12, %arg4, %arg13, %arg5 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%arg10, %arg11, %arg12, %arg13 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) [original_read_memrefs(%arg10, %arg0, %arg2, %arg11, %arg0, %arg3, %arg12, %arg0, %arg4, %arg13, %arg0, %arg5 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg10, %arg11, %arg12, %arg13 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>, %arg21: memref<16x16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>, %arg24: memref<16xi32>, %arg25: memref<16x16xi32>, %arg26: memref<16xi32>, %arg27: memref<16xi32>, %arg28: memref<16xi32>, %arg29: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg26, %arg18, %arg19, %arg27, %arg21, %arg28, %arg23, %arg29, %arg25 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg30: memref<16xi32>, %arg31: memref<16xi32>, %arg32: memref<16x16xi32>, %arg33: memref<16xi32>, %arg34: memref<16x16xi32>, %arg35: memref<16xi32>, %arg36: memref<16x16xi32>, %arg37: memref<16xi32>, %arg38: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg30[%2] : memref<16xi32>
        %5 = memref.load %arg31[%3] : memref<16xi32>
        %6 = memref.load %arg32[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg30[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg30[%2] : memref<16xi32>
        %11 = memref.load %arg31[%9] : memref<16xi32>
        %12 = memref.load %arg32[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg30[%2] : memref<16xi32>
        %15 = memref.load %arg33[%2] : memref<16xi32>
        %16 = memref.load %arg31[%3] : memref<16xi32>
        %17 = memref.load %arg34[%2, %3] : memref<16x16xi32>
        %18 = arith.muli %16, %17 : i32
        %19 = arith.addi %15, %18 : i32
        memref.store %19, %arg33[%2] : memref<16xi32>
        %20 = arith.addi %3, %c1 : index
        %21 = memref.load %arg33[%2] : memref<16xi32>
        %22 = memref.load %arg31[%20] : memref<16xi32>
        %23 = memref.load %arg34[%2, %20] : memref<16x16xi32>
        %24 = arith.muli %22, %23 : i32
        %25 = arith.addi %21, %24 : i32
        memref.store %25, %arg33[%2] : memref<16xi32>
        %26 = memref.load %arg35[%2] : memref<16xi32>
        %27 = memref.load %arg31[%3] : memref<16xi32>
        %28 = memref.load %arg36[%2, %3] : memref<16x16xi32>
        %29 = arith.muli %27, %28 : i32
        %30 = arith.addi %26, %29 : i32
        memref.store %30, %arg35[%2] : memref<16xi32>
        %31 = arith.addi %3, %c1 : index
        %32 = memref.load %arg35[%2] : memref<16xi32>
        %33 = memref.load %arg31[%31] : memref<16xi32>
        %34 = memref.load %arg36[%2, %31] : memref<16x16xi32>
        %35 = arith.muli %33, %34 : i32
        %36 = arith.addi %32, %35 : i32
        memref.store %36, %arg35[%2] : memref<16xi32>
        %37 = memref.load %arg37[%2] : memref<16xi32>
        %38 = memref.load %arg31[%3] : memref<16xi32>
        %39 = memref.load %arg38[%2, %3] : memref<16x16xi32>
        %40 = arith.muli %38, %39 : i32
        %41 = arith.addi %37, %40 : i32
        memref.store %41, %arg37[%2] : memref<16xi32>
        %42 = arith.addi %3, %c1 : index
        %43 = memref.load %arg37[%2] : memref<16xi32>
        %44 = memref.load %arg31[%42] : memref<16xi32>
        %45 = memref.load %arg38[%2, %42] : memref<16x16xi32>
        %46 = arith.muli %44, %45 : i32
        %47 = arith.addi %43, %46 : i32
        memref.store %47, %arg37[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg18, %arg19, %arg20, %arg21, %arg22, %arg23, %arg24, %arg25 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg26, %arg27, %arg28, %arg29 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>)
    }
    %dependency_read_out_0:9, %dependency_write_out_1:4 = taskflow.task @fused_sibling dependency_read_in(%dependency_write_out#0, %arg1, %arg6, %dependency_write_out#1, %arg7, %dependency_write_out#2, %arg8, %dependency_write_out#3, %arg9 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>) dependency_write_in(%dependency_write_out#0, %dependency_write_out#1, %dependency_write_out#2, %dependency_write_out#3 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) [original_read_memrefs(%arg10, %arg1, %arg6, %arg11, %arg1, %arg7, %arg12, %arg1, %arg8, %arg13, %arg1, %arg9 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16x16xi32>), original_write_memrefs(%arg10, %arg11, %arg12, %arg13 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16x16xi32>, %arg20: memref<16xi32>, %arg21: memref<16x16xi32>, %arg22: memref<16xi32>, %arg23: memref<16x16xi32>, %arg24: memref<16xi32>, %arg25: memref<16x16xi32>, %arg26: memref<16xi32>, %arg27: memref<16xi32>, %arg28: memref<16xi32>, %arg29: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg26, %arg18, %arg19, %arg27, %arg21, %arg28, %arg23, %arg29, %arg25 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>) {
      ^bb0(%arg30: memref<16xi32>, %arg31: memref<16xi32>, %arg32: memref<16x16xi32>, %arg33: memref<16xi32>, %arg34: memref<16x16xi32>, %arg35: memref<16xi32>, %arg36: memref<16x16xi32>, %arg37: memref<16xi32>, %arg38: memref<16x16xi32>):
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 16 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 2 : index, upper_bound = 16 : index} : index
        %4 = memref.load %arg30[%2] : memref<16xi32>
        %5 = memref.load %arg31[%3] : memref<16xi32>
        %6 = memref.load %arg32[%2, %3] : memref<16x16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg30[%2] : memref<16xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg30[%2] : memref<16xi32>
        %11 = memref.load %arg31[%9] : memref<16xi32>
        %12 = memref.load %arg32[%2, %9] : memref<16x16xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg30[%2] : memref<16xi32>
        %15 = memref.load %arg33[%2] : memref<16xi32>
        %16 = memref.load %arg31[%3] : memref<16xi32>
        %17 = memref.load %arg34[%2, %3] : memref<16x16xi32>
        %18 = arith.muli %16, %17 : i32
        %19 = arith.addi %15, %18 : i32
        memref.store %19, %arg33[%2] : memref<16xi32>
        %20 = arith.addi %3, %c1 : index
        %21 = memref.load %arg33[%2] : memref<16xi32>
        %22 = memref.load %arg31[%20] : memref<16xi32>
        %23 = memref.load %arg34[%2, %20] : memref<16x16xi32>
        %24 = arith.muli %22, %23 : i32
        %25 = arith.addi %21, %24 : i32
        memref.store %25, %arg33[%2] : memref<16xi32>
        %26 = memref.load %arg35[%2] : memref<16xi32>
        %27 = memref.load %arg31[%3] : memref<16xi32>
        %28 = memref.load %arg36[%2, %3] : memref<16x16xi32>
        %29 = arith.muli %27, %28 : i32
        %30 = arith.addi %26, %29 : i32
        memref.store %30, %arg35[%2] : memref<16xi32>
        %31 = arith.addi %3, %c1 : index
        %32 = memref.load %arg35[%2] : memref<16xi32>
        %33 = memref.load %arg31[%31] : memref<16xi32>
        %34 = memref.load %arg36[%2, %31] : memref<16x16xi32>
        %35 = arith.muli %33, %34 : i32
        %36 = arith.addi %32, %35 : i32
        memref.store %36, %arg35[%2] : memref<16xi32>
        %37 = memref.load %arg37[%2] : memref<16xi32>
        %38 = memref.load %arg31[%3] : memref<16xi32>
        %39 = memref.load %arg38[%2, %3] : memref<16x16xi32>
        %40 = arith.muli %38, %39 : i32
        %41 = arith.addi %37, %40 : i32
        memref.store %41, %arg37[%2] : memref<16xi32>
        %42 = arith.addi %3, %c1 : index
        %43 = memref.load %arg37[%2] : memref<16xi32>
        %44 = memref.load %arg31[%42] : memref<16xi32>
        %45 = memref.load %arg38[%2, %42] : memref<16x16xi32>
        %46 = arith.muli %44, %45 : i32
        %47 = arith.addi %43, %46 : i32
        memref.store %47, %arg37[%2] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg18, %arg19, %arg20, %arg21, %arg22, %arg23, %arg24, %arg25 : memref<16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>, memref<16xi32>, memref<16x16xi32>) writes(%arg26, %arg27, %arg28, %arg29 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>)
    }
    %dependency_read_out_2:5, %dependency_write_out_3 = taskflow.task @fused_pc dependency_read_in(%dependency_write_out_1#1, %arg14, %dependency_write_out_1#0, %dependency_write_out_1#3, %dependency_write_out_1#2 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) dependency_write_in(%arg15, %arg16 : memref<16xi32>, memref<16xi32>) [original_read_memrefs(%arg11, %arg14, %arg10, %arg13, %arg12, %arg15 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>), original_write_memrefs(%arg15, %arg16 : memref<16xi32>, memref<16xi32>)] : (memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) -> (memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) {
    ^bb0(%arg17: memref<16xi32>, %arg18: memref<16xi32>, %arg19: memref<16xi32>, %arg20: memref<16xi32>, %arg21: memref<16xi32>, %arg22: memref<16xi32>, %arg23: memref<16xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
      neura.kernel inputs(%arg17, %arg18, %arg19, %arg20, %arg22, %arg21, %arg23 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) {
      ^bb0(%arg24: memref<16xi32>, %arg25: memref<16xi32>, %arg26: memref<16xi32>, %arg27: memref<16xi32>, %arg28: memref<16xi32>, %arg29: memref<16xi32>, %arg30: memref<16xi32>):
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %1 = neura.counter {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 4 : index, upper_bound = 16 : index} : index
        %2 = memref.load %arg24[%1] : memref<16xi32>
        %3 = memref.load %arg25[%1] : memref<16xi32>
        %4 = arith.muli %2, %3 : i32
        %5 = memref.load %arg26[%1] : memref<16xi32>
        %6 = memref.load %arg27[%1] : memref<16xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg28[%1] : memref<16xi32>
        %9 = arith.addi %1, %c1 : index
        %10 = memref.load %arg24[%9] : memref<16xi32>
        %11 = memref.load %arg25[%9] : memref<16xi32>
        %12 = arith.muli %10, %11 : i32
        %13 = memref.load %arg26[%9] : memref<16xi32>
        %14 = memref.load %arg27[%9] : memref<16xi32>
        %15 = arith.muli %13, %14 : i32
        %16 = arith.addi %12, %15 : i32
        memref.store %16, %arg28[%9] : memref<16xi32>
        %17 = arith.addi %1, %c2 : index
        %18 = memref.load %arg24[%17] : memref<16xi32>
        %19 = memref.load %arg25[%17] : memref<16xi32>
        %20 = arith.muli %18, %19 : i32
        %21 = memref.load %arg26[%17] : memref<16xi32>
        %22 = memref.load %arg27[%17] : memref<16xi32>
        %23 = arith.muli %21, %22 : i32
        %24 = arith.addi %20, %23 : i32
        memref.store %24, %arg28[%17] : memref<16xi32>
        %25 = arith.addi %1, %c3 : index
        %26 = memref.load %arg24[%25] : memref<16xi32>
        %27 = memref.load %arg25[%25] : memref<16xi32>
        %28 = arith.muli %26, %27 : i32
        %29 = memref.load %arg26[%25] : memref<16xi32>
        %30 = memref.load %arg27[%25] : memref<16xi32>
        %31 = arith.muli %29, %30 : i32
        %32 = arith.addi %28, %31 : i32
        memref.store %32, %arg28[%25] : memref<16xi32>
        %33 = memref.load %arg29[%1] : memref<16xi32>
        %34 = arith.muli %8, %8 : i32
        %35 = arith.muli %33, %34 : i32
        memref.store %35, %arg30[%1] : memref<16xi32>
        %36 = arith.addi %1, %c1 : index
        %37 = memref.load %arg29[%36] : memref<16xi32>
        %38 = arith.muli %16, %16 : i32
        %39 = arith.muli %37, %38 : i32
        memref.store %39, %arg30[%36] : memref<16xi32>
        %40 = arith.addi %1, %c2 : index
        %41 = memref.load %arg29[%40] : memref<16xi32>
        %42 = arith.muli %24, %24 : i32
        %43 = arith.muli %41, %42 : i32
        memref.store %43, %arg30[%40] : memref<16xi32>
        %44 = arith.addi %1, %c3 : index
        %45 = memref.load %arg29[%44] : memref<16xi32>
        %46 = arith.muli %32, %32 : i32
        %47 = arith.muli %45, %46 : i32
        memref.store %47, %arg30[%44] : memref<16xi32>
        neura.yield
      }
      taskflow.yield reads(%arg17, %arg18, %arg19, %arg20, %arg21 : memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>, memref<16xi32>) writes(%arg23 : memref<16xi32>)
    }
    return
  }
}

