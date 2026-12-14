// Define a GPU kernel and launch it across 2 blocks x 4 threads = 8 elements
module attributes {gpu.container_module} {
  gpu.module @kernels {
    gpu.func @scale_array(%data: memref<8xf32>, %factor: f32) kernel {
      %gid = gpu.global_id x
      %v = memref.load %data[%gid] : memref<8xf32>
      %scaled = arith.mulf %v, %factor : f32
      memref.store %scaled, %data[%gid] : memref<8xf32>
      gpu.return
    }
  }
  func.func @launch_scale(%data: memref<8xf32>) {
    %c1 = arith.constant 1 : index
    %c2 = arith.constant 2 : index
    %c4 = arith.constant 4 : index
    %factor = arith.constant 3.0 : f32
    gpu.launch_func @kernels::@scale_array
      blocks in (%c2, %c1, %c1) threads in (%c4, %c1, %c1)
      args(%data : memref<8xf32>, %factor : f32)
    return
  }
}
