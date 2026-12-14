const std = @import("std");

const Status = enum { ready, busy, failed };

fn describe(status: Status) []const u8 {
    return switch (status) {
        .ready => "ready",
        .busy => "busy",
        .failed => "failed",
    };
}

pub fn main() void {
    std.debug.print("{s}\n", .{describe(.ready)});
}
