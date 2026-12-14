const std = @import("std");

fn runWithTrace(trace: *[3][]const u8) void {
    var index: usize = 0;
    trace[index] = "open";
    index += 1;
    defer {
        trace[index] = "close";
    }
    trace[index] = "work";
    index += 1;
}

pub fn main() void {
    var trace: [3][]const u8 = undefined;
    runWithTrace(&trace);
    std.debug.print("{s}, {s}, {s}\n", .{ trace[0], trace[1], trace[2] });
}
