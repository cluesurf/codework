use std::mem::{offset_of, size_of};

#[repr(C)]
struct PacketHeader {
    tag: u8,
    flags: u8,
    length: u16,
}

fn main() {
    println!(
        "size={} offsets=({}, {}, {})",
        size_of::<PacketHeader>(),
        offset_of!(PacketHeader, tag),
        offset_of!(PacketHeader, flags),
        offset_of!(PacketHeader, length),
    );
}
