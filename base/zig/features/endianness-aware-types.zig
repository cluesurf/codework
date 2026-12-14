const std = @import("std");

const NetworkHeader = struct {
    port_bytes: [2]u8,

    pub fn init(port: u16) NetworkHeader {
        var header: NetworkHeader = undefined;
        std.mem.writeInt(u16, &header.port_bytes, port, .big);
        return header;
    }

    pub fn port(self: NetworkHeader) u16 {
        return std.mem.readInt(u16, &self.port_bytes, .big);
    }
};

pub fn main() void {
    const header = NetworkHeader.init(8080);
    std.debug.print("[0x{X:0>2}, 0x{X:0>2}] -> {d}\n", .{
        header.port_bytes[0],
        header.port_bytes[1],
        header.port(),
    });
}
