struct Parameters {
    dimension: u32,
}

@group(0) @binding(0) var<uniform> params: Parameters;
@group(0) @binding(1) var<storage, read> matrix_a: array<f32>;
@group(0) @binding(2) var<storage, read> matrix_b: array<f32>;
@group(0) @binding(3) var<storage, read_write> matrix_c: array<f32>;

var<workgroup> tile_a: array<array<f32, 16>, 16>;
var<workgroup> tile_b: array<array<f32, 16>, 16>;

@compute @workgroup_size(16, 16, 1)
fn main(
    @builtin(workgroup_id) workgroup_id: vec3<u32>,
    @builtin(local_invocation_id) local_invocation_id: vec3<u32>,
) {
    let local_x = local_invocation_id.x;
    let local_y = local_invocation_id.y;
    let column = workgroup_id.x * 16u + local_x;
    let row = workgroup_id.y * 16u + local_y;

    var accumulator: f32 = 0.0;
    let tile_count = (params.dimension + 15u) / 16u;

    for (var tile_index: u32 = 0u; tile_index < tile_count; tile_index = tile_index + 1u) {
        let a_column = tile_index * 16u + local_x;
        let b_row = tile_index * 16u + local_y;

        if (row < params.dimension && a_column < params.dimension) {
            tile_a[local_y][local_x] = matrix_a[row * params.dimension + a_column];
        } else {
            tile_a[local_y][local_x] = 0.0;
        }

        if (b_row < params.dimension && column < params.dimension) {
            tile_b[local_y][local_x] = matrix_b[b_row * params.dimension + column];
        } else {
            tile_b[local_y][local_x] = 0.0;
        }

        workgroupBarrier();

        for (var k: u32 = 0u; k < 16u; k = k + 1u) {
            accumulator = accumulator + tile_a[local_y][k] * tile_b[k][local_x];
        }

        workgroupBarrier();
    }

    if (row < params.dimension && column < params.dimension) {
        matrix_c[row * params.dimension + column] = accumulator;
    }
}
