const std = @import("std");

const FakePlatform = struct {
    pub fn clock() []const u8 {
        return "12:00";
    }
};

fn App(comptime Platform: type) type {
    return struct {
        pub const Greeter = struct {
            pub fn hello(buffer: []u8) ![]const u8 {
                return std.fmt.bufPrint(buffer, "hello at {s}", .{Platform.clock()});
            }
        };
    };
}

pub fn main() !void {
    var buffer: [32]u8 = undefined;
    const message = try App(FakePlatform).Greeter.hello(&buffer);
    // _ = Clock.now(); // compile error: use of undeclared identifier 'Clock'
    std.debug.print("{s}\n", .{message});
}
