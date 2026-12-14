fn inspectBits(value: u32) -> vec3<u32> {
    let popcount = countOneBits(value);
    let leadingZeros = countLeadingZeros(value);
    let rotated = (value << 4u) | (value >> 28u);
    return vec3<u32>(popcount, leadingZeros, rotated);
}
