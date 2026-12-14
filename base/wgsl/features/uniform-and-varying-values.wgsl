@group(0) @binding(0) var<uniform> scale: f32;
@group(0) @binding(1) var<storage, read_write> offsets: array<f32>;

@compute @workgroup_size(64)
fn scaleOffsets(@builtin(global_invocation_id) gid: vec3<u32>) {
    let lane = gid.x;
    if (lane < arrayLength(&offsets)) {
        offsets[lane] = offsets[lane] * scale;
    }
}
