const std = @import("std");

const User = struct { id: u32, name: []const u8 };

fn fieldNames(comptime T: type) [std.meta.fields(T).len][]const u8 {
    const fields = std.meta.fields(T);
    var names: [fields.len][]const u8 = undefined;
    inline for (fields, 0..) |field, index| {
        names[index] = field.name;
    }
    return names;
}

pub fn main() void {
    const names = comptime fieldNames(User);
    std.debug.print("{s}, {s} ({d})\n", .{ names[0], names[1], names.len });
}
