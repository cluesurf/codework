struct Parameters {
    count: u32,
    alpha: f32,
}

@group(0) @binding(0) var<uniform> params: Parameters;
@group(0) @binding(1) var<storage, read> input_x: array<f32>;
@group(0) @binding(2) var<storage, read> initial_y: array<f32>;
@group(0) @binding(3) var<storage, read> actual_y: array<f32>;
@group(0) @binding(4) var<storage, read_write> error_count: atomic<u32>;

@compute @workgroup_size(256, 1, 1)
fn main(@builtin(global_invocation_id) global_id: vec3<u32>) {
    let index = global_id.x;
    if (index < params.count) {
        let expected = params.alpha * input_x[index] + initial_y[index];
        if (abs(actual_y[index] - expected) > 1e-4) {
            atomicAdd(&error_count, 1u);
        }
    }
}
