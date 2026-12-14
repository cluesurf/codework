struct Parameters {
    width: i32,
    height: i32,
}

@group(0) @binding(0) var<uniform> params: Parameters;
@group(0) @binding(1) var<storage, read> input_image: array<f32>;
@group(0) @binding(2) var<storage, read_write> output_magnitude: array<f32>;

fn sample_clamped(x: i32, y: i32) -> f32 {
    let cx = clamp(x, 0, params.width - 1);
    let cy = clamp(y, 0, params.height - 1);
    return input_image[u32(cy * params.width + cx)];
}

@compute @workgroup_size(16, 16, 1)
fn main(@builtin(global_invocation_id) global_id: vec3<u32>) {
    let x = i32(global_id.x);
    let y = i32(global_id.y);
    if (x >= params.width || y >= params.height) {
        return;
    }

    let top_left = sample_clamped(x - 1, y - 1);
    let top_mid = sample_clamped(x, y - 1);
    let top_right = sample_clamped(x + 1, y - 1);
    let mid_left = sample_clamped(x - 1, y);
    let mid_right = sample_clamped(x + 1, y);
    let bottom_left = sample_clamped(x - 1, y + 1);
    let bottom_mid = sample_clamped(x, y + 1);
    let bottom_right = sample_clamped(x + 1, y + 1);

    let gradient_x =
        -top_left + top_right - 2.0 * mid_left + 2.0 * mid_right - bottom_left + bottom_right;
    let gradient_y =
        -top_left - 2.0 * top_mid - top_right + bottom_left + 2.0 * bottom_mid + bottom_right;

    output_magnitude[u32(y * params.width + x)] =
        sqrt(gradient_x * gradient_x + gradient_y * gradient_y);
}
