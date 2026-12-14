@group(0) @binding(0) var<storage, read> inputData: array<i32, 4>;
@group(0) @binding(1) var<storage, read_write> outputData: array<i32, 4>;
var<workgroup> buf: array<i32, 4>;

@compute @workgroup_size(4)
fn neighborSum(@builtin(local_invocation_index) tid: u32) {
    buf[tid] = inputData[tid];
    workgroupBarrier();
    outputData[tid] = buf[(tid + 1u) % 4u] + buf[tid];
}
