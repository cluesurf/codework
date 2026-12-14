const std = @import("std");

const GreetOptions = struct {
    punctuation: []const u8 = "!",
};

fn greet(buffer: []u8, name: []const u8, options: GreetOptions) ![]const u8 {
    return std.fmt.bufPrint(buffer, "Hello, {s}{s}", .{ name, options.punctuation });
}

pub fn main() !void {
    var first_buffer: [32]u8 = undefined;
    var second_buffer: [32]u8 = undefined;
    const default_message = try greet(&first_buffer, "Ada", .{});
    const custom_message = try greet(&second_buffer, "Ada", .{ .punctuation = "?" });
    std.debug.print("{s}\n{s}\n", .{ default_message, custom_message });
}
