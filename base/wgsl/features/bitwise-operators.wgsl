fn bitwiseOps() -> vec4<u32> {
    let maskA: u32 = 12u;
    let maskB: u32 = 10u;
    let bitAnd = maskA & maskB;
    let bitOr = maskA | maskB;
    let bitXor = maskA ^ maskB;
    let bitNot = (~maskA) & 0xFu;
    return vec4<u32>(bitAnd, bitOr, bitXor, bitNot);
}
