c struct PacketHeader {
    tag: u8;
    flags: u8;
    length: u16;
}

fn main(): i32 {
    const size_ok: bool = sizeof(PacketHeader) == 4;
    const offsets_ok: bool = offsetof(PacketHeader, tag) == 0
        && offsetof(PacketHeader, flags) == 1
        && offsetof(PacketHeader, length) == 2;
    return if size_ok && offsets_ok { 0 } else { 1 };
}
