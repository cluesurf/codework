struct Parameters {
    count: u32,
}

@group(0) @binding(0) var<uniform> params: Parameters;
@group(0) @binding(1) var<storage, read> values: array<f32>;
@group(0) @binding(2) var<storage, read_write> group_sums: array<f32>;

var<workgroup> scratch: array<f32, 256>;

@compute @workgroup_size(256, 1, 1)
fn main(
    @builtin(workgroup_id) workgroup_id: vec3<u32>,
    @builtin(local_invocation_id) local_invocation_id: vec3<u32>,
) {
    let local_id = local_invocation_id.x;
    let global_id = workgroup_id.x * 512u + local_id;

    var accumulator: f32 = 0.0;
    if (global_id < params.count) {
        accumulator = accumulator + values[global_id];
    }
    if (global_id + 256u < params.count) {
        accumulator = accumulator + values[global_id + 256u];
    }
    scratch[local_id] = accumulator;
    workgroupBarrier();

    var stride: u32 = 128u;
    loop {
        if (stride == 0u) {
            break;
        }
        if (local_id < stride) {
            scratch[local_id] = scratch[local_id] + scratch[local_id + stride];
        }
        workgroupBarrier();
        stride = stride >> 1u;
    }

    if (local_id == 0u) {
        group_sums[workgroup_id.x] = scratch[0];
    }
}
