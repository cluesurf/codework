struct Parameters {
    dimension: u32,
}

@group(0) @binding(0) var<uniform> params: Parameters;
@group(0) @binding(1) var<storage, read> matrix_a: array<f32>;
@group(0) @binding(2) var<storage, read> matrix_b: array<f32>;
@group(0) @binding(3) var<storage, read> matrix_c: array<f32>;
@group(0) @binding(4) var<storage, read_write> error_count: atomic<u32>;

@compute @workgroup_size(16, 16, 1)
fn main(@builtin(global_invocation_id) global_id: vec3<u32>) {
    let column = global_id.x;
    let row = global_id.y;
    if (row >= params.dimension || column >= params.dimension) {
        return;
    }

    var reference: f32 = 0.0;
    for (var k: u32 = 0u; k < params.dimension; k = k + 1u) {
        reference = reference + matrix_a[row * params.dimension + k] * matrix_b[k * params.dimension + column];
    }

    if (abs(matrix_c[row * params.dimension + column] - reference) > 1e-3) {
        atomicAdd(&error_count, 1u);
    }
}
