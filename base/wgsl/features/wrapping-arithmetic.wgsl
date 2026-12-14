fn wrappingU8() -> vec2<u32> {
    let wrappedAdd: u32 = (250u + 10u) & 0xFFu;
    let wrappedSub: u32 = (2u - 5u) & 0xFFu;
    return vec2<u32>(wrappedAdd, wrappedSub);
}
