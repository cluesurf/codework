const std = @import("std");

const Greeter = struct {
    ptr: *anyopaque,
    greetFn: *const fn (*anyopaque, []u8, []const u8) std.fmt.BufPrintError![]const u8,

    pub fn greet(self: Greeter, buffer: []u8, name: []const u8) ![]const u8 {
        return self.greetFn(self.ptr, buffer, name);
    }
};

const FriendlyGreeter = struct {
    prefix: []const u8,

    fn greetImpl(ptr: *anyopaque, buffer: []u8, name: []const u8) std.fmt.BufPrintError![]const u8 {
        const self: *FriendlyGreeter = @ptrCast(@alignCast(ptr));
        return std.fmt.bufPrint(buffer, "{s}, {s}!", .{ self.prefix, name });
    }

    pub fn greeter(self: *FriendlyGreeter) Greeter {
        return .{ .ptr = self, .greetFn = &greetImpl };
    }
};

pub fn main() !void {
    var friendly: FriendlyGreeter = .{ .prefix = "Hello" };
    const greeter: Greeter = friendly.greeter();
    var buffer: [32]u8 = undefined;
    std.debug.print("{s}\n", .{try greeter.greet(&buffer, "Ada")});
}
