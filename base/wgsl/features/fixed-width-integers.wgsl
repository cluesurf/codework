fn fixedWidthSizes() -> vec3<u32> {
    let signedVal: i32 = 127i;
    let port: u32 = 65535u;
    let counter: vec2<u32> = vec2<u32>(0xD4A51000u, 0xE8u);
    _ = signedVal;
    _ = port;
    _ = counter;
    return vec3<u32>(4u, 4u, 8u);
}
