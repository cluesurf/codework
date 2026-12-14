const std = @import("std");

export const BOOT_MAGIC: u32 linksection(".boot_header") = 0xCAFEBABE;

pub fn main() void {
    std.debug.print("0x{X}\n", .{BOOT_MAGIC});
}
