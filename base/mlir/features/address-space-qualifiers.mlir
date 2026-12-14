// Explicit global and workgroup-shared GPU memory space qualifiers
gpu.module @kernels {
  gpu.func @add_bias(
      %bias: f32,
      %values: memref<?xf32, #gpu.address_space<global>>)
      workgroup(%tile: memref<4xf32, #gpu.address_space<workgroup>>) kernel {
    %tid = gpu.thread_id x
    %gid = gpu.global_id x
    %v = memref.load %values[%gid] : memref<?xf32, #gpu.address_space<global>>
    memref.store %v, %tile[%tid] : memref<4xf32, #gpu.address_space<workgroup>>
    gpu.barrier
    %cached = memref.load %tile[%tid] : memref<4xf32, #gpu.address_space<workgroup>>
    %sum = arith.addf %cached, %bias : f32
    memref.store %sum, %values[%gid] : memref<?xf32, #gpu.address_space<global>>
    gpu.return
  }
}
