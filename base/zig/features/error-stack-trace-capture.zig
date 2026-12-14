const std = @import("std");

fn parseDigit(text: []const u8) !u8 {
    if (text.len != 1 or text[0] < '0' or text[0] > '9') return error.InvalidDigit;
    return text[0] - '0';
}

fn parsePort(text: []const u8) !u8 {
    return try parseDigit(text);
}

fn loadPort(text: []const u8) !u8 {
    return try parsePort(text);
}

pub fn main() void {
    std.debug.print("ok={any}\n", .{loadPort("8")});
    _ = loadPort("x") catch |err| {
        std.debug.print("err={s}\n", .{@errorName(err)});
        if (@errorReturnTrace()) |trace| std.debug.dumpStackTrace(trace.*);
    };
}
