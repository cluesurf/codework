@group(0) @binding(0) var<storage, read> inputBuf: array<f32>;
@group(0) @binding(1) var<storage, read_write> outputBuf: array<f32>;

@compute @workgroup_size(64)
fn doubleValues(@builtin(global_invocation_id) gid: vec3<u32>) {
    let idx = gid.x;
    if (idx < arrayLength(&inputBuf)) {
        outputBuf[idx] = inputBuf[idx] * 2.0;
    }
}
