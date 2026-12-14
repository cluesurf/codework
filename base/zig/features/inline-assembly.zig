const std = @import("std");
const builtin = @import("builtin");

fn addAsm(left: u64, right: u64) u64 {
    return switch (builtin.cpu.arch) {
        .aarch64 => asm ("add %[ret], %[a], %[b]"
            : [ret] "=r" (-> u64),
            : [a] "r" (left),
              [b] "r" (right),
        ),
        .x86_64 => asm ("add %[b], %[a]"
            : [ret] "={rax}" (-> u64),
            : [a] "{rax}" (left),
              [b] "r" (right),
        ),
        else => left + right,
    };
}

pub fn main() void {
    std.debug.print("{d}\n", .{addAsm(19, 23)});
}
