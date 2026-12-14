struct Parameters {
    group_count: u32,
    expected_total: f32,
}

struct VerificationResult {
    passed: u32,
    computed_total: f32,
}

@group(0) @binding(0) var<uniform> params: Parameters;
@group(0) @binding(1) var<storage, read> group_sums: array<f32>;
@group(0) @binding(2) var<storage, read_write> result: VerificationResult;

@compute @workgroup_size(1, 1, 1)
fn main(@builtin(global_invocation_id) global_id: vec3<u32>) {
    if (global_id.x == 0u) {
        var total: f32 = 0.0;
        for (var i: u32 = 0u; i < params.group_count; i = i + 1u) {
            total = total + group_sums[i];
        }
        result.computed_total = total;
        if (abs(total - params.expected_total) <= 1e-2) {
            result.passed = 1u;
        } else {
            result.passed = 0u;
        }
    }
}
