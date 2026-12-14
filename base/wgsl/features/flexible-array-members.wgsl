struct BytePacket {
    length: u32,
    bytes: array<u32>,
}

@group(0) @binding(0) var<storage, read> packet: BytePacket;
@group(0) @binding(1) var<storage, read_write> totalOut: u32;

@compute @workgroup_size(1)
fn sumPacket() {
    var sum: u32 = 0u;
    let n = min(packet.length, arrayLength(&packet.bytes));
    for (var i = 0u; i < n; i = i + 1u) {
        sum += packet.bytes[i];
    }
    totalOut = sum;
}
