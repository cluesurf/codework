fn shiftOps() -> vec3<u32> {
    let leftShifted: u32 = 3u << 2u;
    let arithRight: i32 = (-16i) >> 2u;
    let logicalRight: u32 = bitcast<u32>(-16i) >> 2u;
    return vec3<u32>(leftShifted, bitcast<u32>(arithRight), logicalRight);
}
