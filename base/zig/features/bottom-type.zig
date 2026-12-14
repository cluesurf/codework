const std = @import("std");

fn fail(message: []const u8) noreturn {
    std.debug.panic("{s}", .{message});
}

fn requirePositive(n: i32) i32 {
    return if (n > 0) n else fail("expected positive integer");
}

pub fn main() void {
    std.debug.print("{d}\n", .{requirePositive(8)});
    // _ = requirePositive(-1); // diverges via noreturn
}
