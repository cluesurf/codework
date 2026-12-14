use std::mem::size_of;

#[repr(C)]
struct Header {
    tag: u8,
    id: u32,
}

#[repr(C, packed)]
struct PackedHeader {
    tag: u8,
    id: u32,
}

fn main() {
    println!("Header={} PackedHeader={}", size_of::<Header>(), size_of::<PackedHeader>());
}
