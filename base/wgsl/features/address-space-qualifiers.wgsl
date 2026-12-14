@group(0) @binding(0) var<uniform> bias: f32;
@group(0) @binding(1) var<storage, read_write> values: array<f32>;
var<workgroup> tile: array<f32, 4>;

@compute @workgroup_size(4)
fn addBias(@builtin(local_invocation_index) lid: u32, @builtin(global_invocation_id) gid: vec3<u32>) {
    tile[lid] = values[gid.x] + bias;
    workgroupBarrier();
    values[gid.x] = tile[lid];
}
