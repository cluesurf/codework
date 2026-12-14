@group(0) @binding(0) var<storage, read_write> message: array<u32, 11>;

// Compiled directly to native GPU machine code (SPIR-V / Metal / DXIL)
@compute @workgroup_size(1)
fn main() {
    let text = array<u32, 11>(72u, 101u, 108u, 108u, 111u, 44u, 32u, 65u, 100u, 97u, 33u);
    for (var i = 0u; i < 11u; i = i + 1u) {
        message[i] = text[i];
    }
}
