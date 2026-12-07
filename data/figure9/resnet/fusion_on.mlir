module {
  func.func @resnet_block(%arg0: memref<4096x576xi32>, %arg1: memref<576xi32>, %arg2: memref<4096xi32>, %arg3: memref<4096xi32>, %arg4: memref<4096x576xi32>, %arg5: memref<576xi32>, %arg6: memref<4096xi32>, %arg7: memref<4096xi32>, %arg8: memref<4096xi32>) {
    %c0_i32 = arith.constant 0 : i32
    %dependency_read_out:3, %dependency_write_out = taskflow.task @Task_0 dependency_read_in(%arg2, %arg0, %arg1 : memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>) dependency_write_in(%arg2 : memref<4096xi32>) [original_read_memrefs(%arg2, %arg0, %arg1 : memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>), original_write_memrefs(%arg2 : memref<4096xi32>)] : (memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>, memref<4096xi32>) -> (memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>, memref<4096xi32>) {
    ^bb0(%arg9: memref<4096xi32>, %arg10: memref<4096x576xi32>, %arg11: memref<576xi32>, %arg12: memref<4096xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 4096 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 576 : index} : index
      neura.kernel inputs(%arg12, %arg10, %arg11 : memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>) {
      ^bb0(%arg13: memref<4096xi32>, %arg14: memref<4096x576xi32>, %arg15: memref<576xi32>):
        %c7 = arith.constant 7 : index
        %c6 = arith.constant 6 : index
        %c5 = arith.constant 5 : index
        %c4 = arith.constant 4 : index
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 4096 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 576 : index} : index
        %4 = memref.load %arg13[%2] : memref<4096xi32>
        %5 = memref.load %arg14[%2, %3] : memref<4096x576xi32>
        %6 = memref.load %arg15[%3] : memref<576xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg13[%2] : memref<4096xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg13[%2] : memref<4096xi32>
        %11 = memref.load %arg14[%2, %9] : memref<4096x576xi32>
        %12 = memref.load %arg15[%9] : memref<576xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg13[%2] : memref<4096xi32>
        %15 = arith.addi %3, %c2 : index
        %16 = memref.load %arg13[%2] : memref<4096xi32>
        %17 = memref.load %arg14[%2, %15] : memref<4096x576xi32>
        %18 = memref.load %arg15[%15] : memref<576xi32>
        %19 = arith.muli %17, %18 : i32
        %20 = arith.addi %16, %19 : i32
        memref.store %20, %arg13[%2] : memref<4096xi32>
        %21 = arith.addi %3, %c3 : index
        %22 = memref.load %arg13[%2] : memref<4096xi32>
        %23 = memref.load %arg14[%2, %21] : memref<4096x576xi32>
        %24 = memref.load %arg15[%21] : memref<576xi32>
        %25 = arith.muli %23, %24 : i32
        %26 = arith.addi %22, %25 : i32
        memref.store %26, %arg13[%2] : memref<4096xi32>
        %27 = arith.addi %3, %c4 : index
        %28 = memref.load %arg13[%2] : memref<4096xi32>
        %29 = memref.load %arg14[%2, %27] : memref<4096x576xi32>
        %30 = memref.load %arg15[%27] : memref<576xi32>
        %31 = arith.muli %29, %30 : i32
        %32 = arith.addi %28, %31 : i32
        memref.store %32, %arg13[%2] : memref<4096xi32>
        %33 = arith.addi %3, %c5 : index
        %34 = memref.load %arg13[%2] : memref<4096xi32>
        %35 = memref.load %arg14[%2, %33] : memref<4096x576xi32>
        %36 = memref.load %arg15[%33] : memref<576xi32>
        %37 = arith.muli %35, %36 : i32
        %38 = arith.addi %34, %37 : i32
        memref.store %38, %arg13[%2] : memref<4096xi32>
        %39 = arith.addi %3, %c6 : index
        %40 = memref.load %arg13[%2] : memref<4096xi32>
        %41 = memref.load %arg14[%2, %39] : memref<4096x576xi32>
        %42 = memref.load %arg15[%39] : memref<576xi32>
        %43 = arith.muli %41, %42 : i32
        %44 = arith.addi %40, %43 : i32
        memref.store %44, %arg13[%2] : memref<4096xi32>
        %45 = arith.addi %3, %c7 : index
        %46 = memref.load %arg13[%2] : memref<4096xi32>
        %47 = memref.load %arg14[%2, %45] : memref<4096x576xi32>
        %48 = memref.load %arg15[%45] : memref<576xi32>
        %49 = arith.muli %47, %48 : i32
        %50 = arith.addi %46, %49 : i32
        memref.store %50, %arg13[%2] : memref<4096xi32>
        neura.yield
      }
      taskflow.yield reads(%arg12, %arg10, %arg11 : memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>) writes(%arg12 : memref<4096xi32>)
    }
    %dependency_read_out_0, %dependency_write_out_1 = taskflow.task @Task_1 dependency_read_in(%dependency_write_out : memref<4096xi32>) dependency_write_in(%arg3 : memref<4096xi32>) value_inputs(%c0_i32 : i32) [original_read_memrefs(%arg2 : memref<4096xi32>), original_write_memrefs(%arg3 : memref<4096xi32>)] : (memref<4096xi32>, memref<4096xi32>, i32) -> (memref<4096xi32>, memref<4096xi32>) {
    ^bb0(%arg9: memref<4096xi32>, %arg10: memref<4096xi32>, %arg11: i32):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 4096 : index} : index
      neura.kernel inputs(%arg9, %arg11, %arg10 : memref<4096xi32>, i32, memref<4096xi32>) {
      ^bb0(%arg12: memref<4096xi32>, %arg13: i32, %arg14: memref<4096xi32>):
        %c7 = arith.constant 7 : index
        %c6 = arith.constant 6 : index
        %c5 = arith.constant 5 : index
        %c4 = arith.constant 4 : index
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %1 = neura.counter {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 4096 : index} : index
        %2 = memref.load %arg12[%1] : memref<4096xi32>
        %3 = arith.cmpi sgt, %2, %arg13 : i32
        %4 = arith.select %3, %2, %arg13 : i32
        memref.store %4, %arg14[%1] : memref<4096xi32>
        %5 = arith.addi %1, %c1 : index
        %6 = memref.load %arg12[%5] : memref<4096xi32>
        %7 = arith.cmpi sgt, %6, %arg13 : i32
        %8 = arith.select %7, %6, %arg13 : i32
        memref.store %8, %arg14[%5] : memref<4096xi32>
        %9 = arith.addi %1, %c2 : index
        %10 = memref.load %arg12[%9] : memref<4096xi32>
        %11 = arith.cmpi sgt, %10, %arg13 : i32
        %12 = arith.select %11, %10, %arg13 : i32
        memref.store %12, %arg14[%9] : memref<4096xi32>
        %13 = arith.addi %1, %c3 : index
        %14 = memref.load %arg12[%13] : memref<4096xi32>
        %15 = arith.cmpi sgt, %14, %arg13 : i32
        %16 = arith.select %15, %14, %arg13 : i32
        memref.store %16, %arg14[%13] : memref<4096xi32>
        %17 = arith.addi %1, %c4 : index
        %18 = memref.load %arg12[%17] : memref<4096xi32>
        %19 = arith.cmpi sgt, %18, %arg13 : i32
        %20 = arith.select %19, %18, %arg13 : i32
        memref.store %20, %arg14[%17] : memref<4096xi32>
        %21 = arith.addi %1, %c5 : index
        %22 = memref.load %arg12[%21] : memref<4096xi32>
        %23 = arith.cmpi sgt, %22, %arg13 : i32
        %24 = arith.select %23, %22, %arg13 : i32
        memref.store %24, %arg14[%21] : memref<4096xi32>
        %25 = arith.addi %1, %c6 : index
        %26 = memref.load %arg12[%25] : memref<4096xi32>
        %27 = arith.cmpi sgt, %26, %arg13 : i32
        %28 = arith.select %27, %26, %arg13 : i32
        memref.store %28, %arg14[%25] : memref<4096xi32>
        %29 = arith.addi %1, %c7 : index
        %30 = memref.load %arg12[%29] : memref<4096xi32>
        %31 = arith.cmpi sgt, %30, %arg13 : i32
        %32 = arith.select %31, %30, %arg13 : i32
        memref.store %32, %arg14[%29] : memref<4096xi32>
        neura.yield
      }
      taskflow.yield reads(%arg9 : memref<4096xi32>) writes(%arg10 : memref<4096xi32>)
    }
    %dependency_read_out_2:3, %dependency_write_out_3 = taskflow.task @Task_2 dependency_read_in(%arg6, %arg4, %arg5 : memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>) dependency_write_in(%arg6 : memref<4096xi32>) [original_read_memrefs(%arg6, %arg4, %arg5 : memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>), original_write_memrefs(%arg6 : memref<4096xi32>)] : (memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>, memref<4096xi32>) -> (memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>, memref<4096xi32>) {
    ^bb0(%arg9: memref<4096xi32>, %arg10: memref<4096x576xi32>, %arg11: memref<576xi32>, %arg12: memref<4096xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 4096 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 576 : index} : index
      neura.kernel inputs(%arg12, %arg10, %arg11 : memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>) {
      ^bb0(%arg13: memref<4096xi32>, %arg14: memref<4096x576xi32>, %arg15: memref<576xi32>):
        %c7 = arith.constant 7 : index
        %c6 = arith.constant 6 : index
        %c5 = arith.constant 5 : index
        %c4 = arith.constant 4 : index
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 0 : index, step = 1 : index, upper_bound = 4096 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 576 : index} : index
        %4 = memref.load %arg13[%2] : memref<4096xi32>
        %5 = memref.load %arg14[%2, %3] : memref<4096x576xi32>
        %6 = memref.load %arg15[%3] : memref<576xi32>
        %7 = arith.muli %5, %6 : i32
        %8 = arith.addi %4, %7 : i32
        memref.store %8, %arg13[%2] : memref<4096xi32>
        %9 = arith.addi %3, %c1 : index
        %10 = memref.load %arg13[%2] : memref<4096xi32>
        %11 = memref.load %arg14[%2, %9] : memref<4096x576xi32>
        %12 = memref.load %arg15[%9] : memref<576xi32>
        %13 = arith.muli %11, %12 : i32
        %14 = arith.addi %10, %13 : i32
        memref.store %14, %arg13[%2] : memref<4096xi32>
        %15 = arith.addi %3, %c2 : index
        %16 = memref.load %arg13[%2] : memref<4096xi32>
        %17 = memref.load %arg14[%2, %15] : memref<4096x576xi32>
        %18 = memref.load %arg15[%15] : memref<576xi32>
        %19 = arith.muli %17, %18 : i32
        %20 = arith.addi %16, %19 : i32
        memref.store %20, %arg13[%2] : memref<4096xi32>
        %21 = arith.addi %3, %c3 : index
        %22 = memref.load %arg13[%2] : memref<4096xi32>
        %23 = memref.load %arg14[%2, %21] : memref<4096x576xi32>
        %24 = memref.load %arg15[%21] : memref<576xi32>
        %25 = arith.muli %23, %24 : i32
        %26 = arith.addi %22, %25 : i32
        memref.store %26, %arg13[%2] : memref<4096xi32>
        %27 = arith.addi %3, %c4 : index
        %28 = memref.load %arg13[%2] : memref<4096xi32>
        %29 = memref.load %arg14[%2, %27] : memref<4096x576xi32>
        %30 = memref.load %arg15[%27] : memref<576xi32>
        %31 = arith.muli %29, %30 : i32
        %32 = arith.addi %28, %31 : i32
        memref.store %32, %arg13[%2] : memref<4096xi32>
        %33 = arith.addi %3, %c5 : index
        %34 = memref.load %arg13[%2] : memref<4096xi32>
        %35 = memref.load %arg14[%2, %33] : memref<4096x576xi32>
        %36 = memref.load %arg15[%33] : memref<576xi32>
        %37 = arith.muli %35, %36 : i32
        %38 = arith.addi %34, %37 : i32
        memref.store %38, %arg13[%2] : memref<4096xi32>
        %39 = arith.addi %3, %c6 : index
        %40 = memref.load %arg13[%2] : memref<4096xi32>
        %41 = memref.load %arg14[%2, %39] : memref<4096x576xi32>
        %42 = memref.load %arg15[%39] : memref<576xi32>
        %43 = arith.muli %41, %42 : i32
        %44 = arith.addi %40, %43 : i32
        memref.store %44, %arg13[%2] : memref<4096xi32>
        %45 = arith.addi %3, %c7 : index
        %46 = memref.load %arg13[%2] : memref<4096xi32>
        %47 = memref.load %arg14[%2, %45] : memref<4096x576xi32>
        %48 = memref.load %arg15[%45] : memref<576xi32>
        %49 = arith.muli %47, %48 : i32
        %50 = arith.addi %46, %49 : i32
        memref.store %50, %arg13[%2] : memref<4096xi32>
        neura.yield
      }
      taskflow.yield reads(%arg12, %arg10, %arg11 : memref<4096xi32>, memref<4096x576xi32>, memref<576xi32>) writes(%arg12 : memref<4096xi32>)
    }
    %dependency_read_out_4:2, %dependency_write_out_5 = taskflow.task @Task_3 dependency_read_in(%dependency_write_out_3, %arg7 : memref<4096xi32>, memref<4096xi32>) dependency_write_in(%arg8 : memref<4096xi32>) [original_read_memrefs(%arg6, %arg7 : memref<4096xi32>, memref<4096xi32>), original_write_memrefs(%arg8 : memref<4096xi32>)] : (memref<4096xi32>, memref<4096xi32>, memref<4096xi32>) -> (memref<4096xi32>, memref<4096xi32>, memref<4096xi32>) {
    ^bb0(%arg9: memref<4096xi32>, %arg10: memref<4096xi32>, %arg11: memref<4096xi32>):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 4096 : index} : index
      neura.kernel inputs(%arg9, %arg10, %arg11 : memref<4096xi32>, memref<4096xi32>, memref<4096xi32>) {
      ^bb0(%arg12: memref<4096xi32>, %arg13: memref<4096xi32>, %arg14: memref<4096xi32>):
        %c7 = arith.constant 7 : index
        %c6 = arith.constant 6 : index
        %c5 = arith.constant 5 : index
        %c4 = arith.constant 4 : index
        %c3 = arith.constant 3 : index
        %c2 = arith.constant 2 : index
        %c1 = arith.constant 1 : index
        %1 = neura.counter {counter_id = 0 : i32, counter_type = "leaf", lower_bound = 0 : index, step = 8 : index, upper_bound = 4096 : index} : index
        %2 = memref.load %arg12[%1] : memref<4096xi32>
        %3 = memref.load %arg13[%1] : memref<4096xi32>
        %4 = arith.addi %2, %3 : i32
        memref.store %4, %arg14[%1] : memref<4096xi32>
        %5 = arith.addi %1, %c1 : index
        %6 = memref.load %arg12[%5] : memref<4096xi32>
        %7 = memref.load %arg13[%5] : memref<4096xi32>
        %8 = arith.addi %6, %7 : i32
        memref.store %8, %arg14[%5] : memref<4096xi32>
        %9 = arith.addi %1, %c2 : index
        %10 = memref.load %arg12[%9] : memref<4096xi32>
        %11 = memref.load %arg13[%9] : memref<4096xi32>
        %12 = arith.addi %10, %11 : i32
        memref.store %12, %arg14[%9] : memref<4096xi32>
        %13 = arith.addi %1, %c3 : index
        %14 = memref.load %arg12[%13] : memref<4096xi32>
        %15 = memref.load %arg13[%13] : memref<4096xi32>
        %16 = arith.addi %14, %15 : i32
        memref.store %16, %arg14[%13] : memref<4096xi32>
        %17 = arith.addi %1, %c4 : index
        %18 = memref.load %arg12[%17] : memref<4096xi32>
        %19 = memref.load %arg13[%17] : memref<4096xi32>
        %20 = arith.addi %18, %19 : i32
        memref.store %20, %arg14[%17] : memref<4096xi32>
        %21 = arith.addi %1, %c5 : index
        %22 = memref.load %arg12[%21] : memref<4096xi32>
        %23 = memref.load %arg13[%21] : memref<4096xi32>
        %24 = arith.addi %22, %23 : i32
        memref.store %24, %arg14[%21] : memref<4096xi32>
        %25 = arith.addi %1, %c6 : index
        %26 = memref.load %arg12[%25] : memref<4096xi32>
        %27 = memref.load %arg13[%25] : memref<4096xi32>
        %28 = arith.addi %26, %27 : i32
        memref.store %28, %arg14[%25] : memref<4096xi32>
        %29 = arith.addi %1, %c7 : index
        %30 = memref.load %arg12[%29] : memref<4096xi32>
        %31 = memref.load %arg13[%29] : memref<4096xi32>
        %32 = arith.addi %30, %31 : i32
        memref.store %32, %arg14[%29] : memref<4096xi32>
        neura.yield
      }
      taskflow.yield reads(%arg9, %arg10 : memref<4096xi32>, memref<4096xi32>) writes(%arg11 : memref<4096xi32>)
    }
    return
  }
}

