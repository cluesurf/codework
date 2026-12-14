const std = @import("std");

// Assigning "abc" to `const count: i32` emits a structured compiler diagnostic:
//   error: expected type 'i32', found '*const [3:0]u8'
const DiagnosticCode = error{ TypeMismatch, OutOfRange };

fn checkInput(valid: bool) DiagnosticCode!i32 {
    if (!valid) return error.TypeMismatch;
    return 42;
}

pub fn main() void {
    const result = checkInput(false) catch |err| {
        std.debug.print("code={s}\n", .{@errorName(err)});
        return;
    };
    std.debug.print("{d}\n", .{result});
}
