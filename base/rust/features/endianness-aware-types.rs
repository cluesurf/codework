#[repr(transparent)]
#[derive(Clone, Copy)]
struct BigEndianU16([u8; 2]);

impl BigEndianU16 {
    const fn from_host(value: u16) -> Self { Self(value.to_be_bytes()) }
    const fn to_host(self) -> u16 { u16::from_be_bytes(self.0) }
    const fn as_bytes(self) -> [u8; 2] { self.0 }
}

#[repr(C)]
struct NetworkHeader {
    port: BigEndianU16,
}

fn main() {
    let header = NetworkHeader { port: BigEndianU16::from_host(8080) };
    assert_eq!(header.port.as_bytes(), [0x1F, 0x90]);
    assert_eq!(header.port.to_host(), 8080);
    println!("{:02X?} -> {}", header.port.as_bytes(), header.port.to_host());
}
