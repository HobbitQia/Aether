module {
  func.func @harris(%arg0: memref<64x64xi32>, %arg1: memref<64x64xi32>, %arg2: memref<64x64xi32>, %arg3: memref<64x64xi32>, %arg4: memref<64x64xi32>, %arg5: memref<64x64xi32>, %arg6: memref<64x64xi32>, %arg7: memref<64x64xi32>, %arg8: memref<64x64xi32>, %arg9: memref<64x64xi32>) {
    %c2_i32 = arith.constant 2 : i32
    %c4_i32 = arith.constant 4 : i32
    %c16_i32 = arith.constant 16 : i32
    %dependency_read_out:2, %dependency_write_out:3 = taskflow.task @fused_pc dependency_read_in(%arg0, %arg0 : memref<64x64xi32>, memref<64x64xi32>) dependency_write_in(%arg1, %arg3, %arg2, %arg4, %arg5 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) value_inputs(%c2_i32, %c2_i32 : i32, i32) [original_read_memrefs(%arg0, %arg1, %arg0, %arg2, %arg1, %arg2 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>), original_write_memrefs(%arg1, %arg3, %arg2, %arg4, %arg5 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, i32, i32) -> (memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>, %arg12: memref<64x64xi32>, %arg13: memref<64x64xi32>, %arg14: memref<64x64xi32>, %arg15: memref<64x64xi32>, %arg16: memref<64x64xi32>, %arg17: i32, %arg18: i32):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
      neura.kernel inputs(%arg10, %arg17, %arg12, %arg13, %arg11, %arg18, %arg14, %arg15, %arg16 : memref<64x64xi32>, i32, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, i32, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) {
      ^bb0(%arg19: memref<64x64xi32>, %arg20: i32, %arg21: memref<64x64xi32>, %arg22: memref<64x64xi32>, %arg23: memref<64x64xi32>, %arg24: i32, %arg25: memref<64x64xi32>, %arg26: memref<64x64xi32>, %arg27: memref<64x64xi32>):
        %c1 = arith.constant 1 : index
        %c-1 = arith.constant -1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 1 : index, step = 1 : index, upper_bound = 63 : index} : index
        %4 = arith.addi %2, %c-1 : index
        %5 = arith.addi %3, %c-1 : index
        %6 = memref.load %arg19[%4, %5] : memref<64x64xi32>
        %7 = arith.addi %2, %c-1 : index
        %8 = memref.load %arg19[%7, %3] : memref<64x64xi32>
        %9 = arith.addi %2, %c-1 : index
        %10 = arith.addi %3, %c1 : index
        %11 = memref.load %arg19[%9, %10] : memref<64x64xi32>
        %12 = arith.addi %2, %c1 : index
        %13 = arith.addi %3, %c-1 : index
        %14 = memref.load %arg19[%12, %13] : memref<64x64xi32>
        %15 = arith.addi %2, %c1 : index
        %16 = memref.load %arg19[%15, %3] : memref<64x64xi32>
        %17 = arith.addi %2, %c1 : index
        %18 = arith.addi %3, %c1 : index
        %19 = memref.load %arg19[%17, %18] : memref<64x64xi32>
        %20 = arith.muli %8, %arg20 : i32
        %21 = arith.muli %16, %arg20 : i32
        %22 = arith.subi %11, %6 : i32
        %23 = arith.subi %19, %14 : i32
        %24 = arith.addi %22, %20 : i32
        %25 = arith.subi %24, %21 : i32
        %26 = arith.addi %25, %23 : i32
        memref.store %26, %arg21[%2, %3] : memref<64x64xi32>
        %27 = arith.muli %26, %26 : i32
        memref.store %27, %arg22[%2, %3] : memref<64x64xi32>
        %28 = arith.addi %2, %c-1 : index
        %29 = arith.addi %3, %c-1 : index
        %30 = memref.load %arg23[%28, %29] : memref<64x64xi32>
        %31 = arith.addi %2, %c-1 : index
        %32 = arith.addi %3, %c1 : index
        %33 = memref.load %arg23[%31, %32] : memref<64x64xi32>
        %34 = arith.addi %3, %c-1 : index
        %35 = memref.load %arg23[%2, %34] : memref<64x64xi32>
        %36 = arith.addi %3, %c1 : index
        %37 = memref.load %arg23[%2, %36] : memref<64x64xi32>
        %38 = arith.addi %2, %c1 : index
        %39 = arith.addi %3, %c-1 : index
        %40 = memref.load %arg23[%38, %39] : memref<64x64xi32>
        %41 = arith.addi %2, %c1 : index
        %42 = arith.addi %3, %c1 : index
        %43 = memref.load %arg23[%41, %42] : memref<64x64xi32>
        %44 = arith.muli %35, %arg24 : i32
        %45 = arith.muli %37, %arg24 : i32
        %46 = arith.subi %40, %30 : i32
        %47 = arith.subi %43, %33 : i32
        %48 = arith.addi %46, %44 : i32
        %49 = arith.subi %48, %45 : i32
        %50 = arith.addi %49, %47 : i32
        memref.store %50, %arg25[%2, %3] : memref<64x64xi32>
        %51 = arith.muli %50, %50 : i32
        memref.store %51, %arg26[%2, %3] : memref<64x64xi32>
        %52 = arith.muli %26, %50 : i32
        memref.store %52, %arg27[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10, %arg11 : memref<64x64xi32>, memref<64x64xi32>) writes(%arg13, %arg15, %arg16 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>)
    }
    %dependency_read_out_0:3, %dependency_write_out_1 = taskflow.task @fused_pc dependency_read_in(%dependency_write_out#2, %dependency_write_out#1, %dependency_write_out#0 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) dependency_write_in(%arg8, %arg7, %arg6, %arg9 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) value_inputs(%c4_i32, %c2_i32, %c16_i32, %c4_i32, %c2_i32, %c16_i32, %c4_i32, %c2_i32, %c16_i32, %c4_i32 : i32, i32, i32, i32, i32, i32, i32, i32, i32, i32) [original_read_memrefs(%arg5, %arg4, %arg3, %arg6, %arg7, %arg8 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>), original_write_memrefs(%arg8, %arg7, %arg6, %arg9 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>)] : (memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32) -> (memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) {
    ^bb0(%arg10: memref<64x64xi32>, %arg11: memref<64x64xi32>, %arg12: memref<64x64xi32>, %arg13: memref<64x64xi32>, %arg14: memref<64x64xi32>, %arg15: memref<64x64xi32>, %arg16: memref<64x64xi32>, %arg17: i32, %arg18: i32, %arg19: i32, %arg20: i32, %arg21: i32, %arg22: i32, %arg23: i32, %arg24: i32, %arg25: i32, %arg26: i32):
      %0 = taskflow.counter attributes {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      %1 = taskflow.counter parent(%0 : index) attributes {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
      neura.kernel inputs(%arg10, %arg17, %arg18, %arg19, %arg13, %arg11, %arg20, %arg21, %arg22, %arg14, %arg12, %arg23, %arg24, %arg25, %arg15, %arg26, %arg16 : memref<64x64xi32>, i32, i32, i32, memref<64x64xi32>, memref<64x64xi32>, i32, i32, i32, memref<64x64xi32>, memref<64x64xi32>, i32, i32, i32, memref<64x64xi32>, i32, memref<64x64xi32>) {
      ^bb0(%arg27: memref<64x64xi32>, %arg28: i32, %arg29: i32, %arg30: i32, %arg31: memref<64x64xi32>, %arg32: memref<64x64xi32>, %arg33: i32, %arg34: i32, %arg35: i32, %arg36: memref<64x64xi32>, %arg37: memref<64x64xi32>, %arg38: i32, %arg39: i32, %arg40: i32, %arg41: memref<64x64xi32>, %arg42: i32, %arg43: memref<64x64xi32>):
        %c1 = arith.constant 1 : index
        %c-1 = arith.constant -1 : index
        %2 = neura.counter {counter_id = 0 : i32, counter_type = "root", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %3 = neura.counter {counter_id = 1 : i32, counter_type = "leaf", lower_bound = 2 : index, step = 1 : index, upper_bound = 62 : index} : index
        %4 = arith.addi %2, %c-1 : index
        %5 = arith.addi %3, %c-1 : index
        %6 = memref.load %arg27[%4, %5] : memref<64x64xi32>
        %7 = arith.addi %2, %c-1 : index
        %8 = memref.load %arg27[%7, %3] : memref<64x64xi32>
        %9 = arith.addi %2, %c-1 : index
        %10 = arith.addi %3, %c1 : index
        %11 = memref.load %arg27[%9, %10] : memref<64x64xi32>
        %12 = arith.addi %3, %c-1 : index
        %13 = memref.load %arg27[%2, %12] : memref<64x64xi32>
        %14 = memref.load %arg27[%2, %3] : memref<64x64xi32>
        %15 = arith.addi %3, %c1 : index
        %16 = memref.load %arg27[%2, %15] : memref<64x64xi32>
        %17 = arith.addi %2, %c1 : index
        %18 = arith.addi %3, %c-1 : index
        %19 = memref.load %arg27[%17, %18] : memref<64x64xi32>
        %20 = arith.addi %2, %c1 : index
        %21 = memref.load %arg27[%20, %3] : memref<64x64xi32>
        %22 = arith.addi %2, %c1 : index
        %23 = arith.addi %3, %c1 : index
        %24 = memref.load %arg27[%22, %23] : memref<64x64xi32>
        %25 = arith.muli %14, %arg28 : i32
        %26 = arith.muli %8, %arg29 : i32
        %27 = arith.muli %13, %arg29 : i32
        %28 = arith.muli %16, %arg29 : i32
        %29 = arith.muli %21, %arg29 : i32
        %30 = arith.addi %6, %26 : i32
        %31 = arith.addi %30, %11 : i32
        %32 = arith.addi %31, %27 : i32
        %33 = arith.addi %32, %25 : i32
        %34 = arith.addi %33, %28 : i32
        %35 = arith.addi %34, %19 : i32
        %36 = arith.addi %35, %29 : i32
        %37 = arith.addi %36, %24 : i32
        %38 = arith.divsi %37, %arg30 : i32
        memref.store %38, %arg31[%2, %3] : memref<64x64xi32>
        %39 = arith.addi %2, %c-1 : index
        %40 = arith.addi %3, %c-1 : index
        %41 = memref.load %arg32[%39, %40] : memref<64x64xi32>
        %42 = arith.addi %2, %c-1 : index
        %43 = memref.load %arg32[%42, %3] : memref<64x64xi32>
        %44 = arith.addi %2, %c-1 : index
        %45 = arith.addi %3, %c1 : index
        %46 = memref.load %arg32[%44, %45] : memref<64x64xi32>
        %47 = arith.addi %3, %c-1 : index
        %48 = memref.load %arg32[%2, %47] : memref<64x64xi32>
        %49 = memref.load %arg32[%2, %3] : memref<64x64xi32>
        %50 = arith.addi %3, %c1 : index
        %51 = memref.load %arg32[%2, %50] : memref<64x64xi32>
        %52 = arith.addi %2, %c1 : index
        %53 = arith.addi %3, %c-1 : index
        %54 = memref.load %arg32[%52, %53] : memref<64x64xi32>
        %55 = arith.addi %2, %c1 : index
        %56 = memref.load %arg32[%55, %3] : memref<64x64xi32>
        %57 = arith.addi %2, %c1 : index
        %58 = arith.addi %3, %c1 : index
        %59 = memref.load %arg32[%57, %58] : memref<64x64xi32>
        %60 = arith.muli %49, %arg33 : i32
        %61 = arith.muli %43, %arg34 : i32
        %62 = arith.muli %48, %arg34 : i32
        %63 = arith.muli %51, %arg34 : i32
        %64 = arith.muli %56, %arg34 : i32
        %65 = arith.addi %41, %61 : i32
        %66 = arith.addi %65, %46 : i32
        %67 = arith.addi %66, %62 : i32
        %68 = arith.addi %67, %60 : i32
        %69 = arith.addi %68, %63 : i32
        %70 = arith.addi %69, %54 : i32
        %71 = arith.addi %70, %64 : i32
        %72 = arith.addi %71, %59 : i32
        %73 = arith.divsi %72, %arg35 : i32
        memref.store %73, %arg36[%2, %3] : memref<64x64xi32>
        %74 = arith.addi %2, %c-1 : index
        %75 = arith.addi %3, %c-1 : index
        %76 = memref.load %arg37[%74, %75] : memref<64x64xi32>
        %77 = arith.addi %2, %c-1 : index
        %78 = memref.load %arg37[%77, %3] : memref<64x64xi32>
        %79 = arith.addi %2, %c-1 : index
        %80 = arith.addi %3, %c1 : index
        %81 = memref.load %arg37[%79, %80] : memref<64x64xi32>
        %82 = arith.addi %3, %c-1 : index
        %83 = memref.load %arg37[%2, %82] : memref<64x64xi32>
        %84 = memref.load %arg37[%2, %3] : memref<64x64xi32>
        %85 = arith.addi %3, %c1 : index
        %86 = memref.load %arg37[%2, %85] : memref<64x64xi32>
        %87 = arith.addi %2, %c1 : index
        %88 = arith.addi %3, %c-1 : index
        %89 = memref.load %arg37[%87, %88] : memref<64x64xi32>
        %90 = arith.addi %2, %c1 : index
        %91 = memref.load %arg37[%90, %3] : memref<64x64xi32>
        %92 = arith.addi %2, %c1 : index
        %93 = arith.addi %3, %c1 : index
        %94 = memref.load %arg37[%92, %93] : memref<64x64xi32>
        %95 = arith.muli %84, %arg38 : i32
        %96 = arith.muli %78, %arg39 : i32
        %97 = arith.muli %83, %arg39 : i32
        %98 = arith.muli %86, %arg39 : i32
        %99 = arith.muli %91, %arg39 : i32
        %100 = arith.addi %76, %96 : i32
        %101 = arith.addi %100, %81 : i32
        %102 = arith.addi %101, %97 : i32
        %103 = arith.addi %102, %95 : i32
        %104 = arith.addi %103, %98 : i32
        %105 = arith.addi %104, %89 : i32
        %106 = arith.addi %105, %99 : i32
        %107 = arith.addi %106, %94 : i32
        %108 = arith.divsi %107, %arg40 : i32
        memref.store %108, %arg41[%2, %3] : memref<64x64xi32>
        %109 = arith.muli %108, %73 : i32
        %110 = arith.muli %38, %38 : i32
        %111 = arith.subi %109, %110 : i32
        %112 = arith.addi %108, %73 : i32
        %113 = arith.muli %112, %112 : i32
        %114 = arith.muli %arg42, %113 : i32
        %115 = arith.subi %111, %114 : i32
        memref.store %115, %arg43[%2, %3] : memref<64x64xi32>
        neura.yield
      }
      taskflow.yield reads(%arg10, %arg11, %arg12 : memref<64x64xi32>, memref<64x64xi32>, memref<64x64xi32>) writes(%arg16 : memref<64x64xi32>)
    }
    return
  }
}

