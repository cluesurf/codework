fn joinTwo(
    first: u32,
    second: u32,
) -> u32 {
    return (first << 8u) | second;
}

fn paletteSample() -> u32 {
    let colors = array<u32, 3>(
        0xFF0000u,
        0x00FF00u,
        0x0000FFu,
    );
    return joinTwo(colors[0], colors[2],);
}
