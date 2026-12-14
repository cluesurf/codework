const std = @import("std");

pub fn main() void {
    const snippet =
        \\{"path": "C:\bin\app"}
        \\{"raw": true}
    ;
    const has_path = std.mem.indexOf(u8, snippet, "C:\\bin\\app") != null;
    const has_key = std.mem.indexOf(u8, snippet, "\"path\"") != null;
    std.debug.print("{any} {any}\n", .{ has_path, has_key });
}
