struct Parameters {
    width: i32,
    height: i32,
}

@group(0) @binding(0) var<uniform> params: Parameters;
@group(0) @binding(1) var<storage, read> input_image: array<f32>;
@group(0) @binding(2) var<storage, read> output_magnitude: array<f32>;
@group(0) @binding(3) var<storage, read_write> error_count: atomic<u32>;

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

    let gx =
        -sample_clamped(x - 1, y - 1) + sample_clamped(x + 1, y - 1)
        - 2.0 * sample_clamped(x - 1, y) + 2.0 * sample_clamped(x + 1, y)
        - sample_clamped(x - 1, y + 1) + sample_clamped(x + 1, y + 1);
    let gy =
        -sample_clamped(x - 1, y - 1) - 2.0 * sample_clamped(x, y - 1)
        - sample_clamped(x + 1, y - 1) + sample_clamped(x - 1, y + 1)
        + 2.0 * sample_clamped(x, y + 1) + sample_clamped(x + 1, y + 1);
    let expected = sqrt(gx * gx + gy * gy);

    if (abs(output_magnitude[u32(y * params.width + x)] - expected) > 1e-4) {
        atomicAdd(&error_count, 1u);
    }
}
