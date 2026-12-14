// Analyzed by wgsl-analyzer for hover types and go-to-definition.
fn greet(userId: u32) -> u32 {
    return userId + 1u;
}

@group(0) @binding(0) var<storage, read_write> outId: u32;

@compute @workgroup_size(1)
fn main() {
    outId = greet(41u);
}
