struct Parameters {
    count: u32,
    alpha: f32,
}

@group(0) @binding(0) var<uniform> params: Parameters;
@group(0) @binding(1) var<storage, read> input_x: array<f32>;
@group(0) @binding(2) var<storage, read_write> output_y: array<f32>;

@compute @workgroup_size(256, 1, 1)
fn main(@builtin(global_invocation_id) global_id: vec3<u32>) {
    let index = global_id.x;
    if (index < params.count) {
        output_y[index] = params.alpha * input_x[index] + output_y[index];
    }
}
