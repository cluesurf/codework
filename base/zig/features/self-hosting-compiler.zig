// Self-hosted Zig bootstrap fixpoint:
// stage1/zig build -p stage2
// stage2/bin/zig build -p stage3
// cmp stage2/bin/zig stage3/bin/zig
const std = @import("std");
const builtin = @import("builtin");

pub fn main() void {
    std.debug.print("zig {s}\n", .{builtin.zig_version_string});
}
