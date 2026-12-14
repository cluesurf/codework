fn lineTotal(unitPrice: i32, quantity: i32) -> i32 {
    return unitPrice * quantity;
}

@group(0) @binding(0) var<storage, read_write> output: i32;

@compute @workgroup_size(1)
fn main() {
    output = lineTotal(15, 3);
}
