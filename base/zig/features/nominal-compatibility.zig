const std = @import("std");

const Account = struct { id: u32 };
const Customer = struct { id: u32 };

fn closeAccount(buffer: []u8, account: Account) ![]const u8 {
    return std.fmt.bufPrint(buffer, "closed-{d}", .{account.id});
}

pub fn main() !void {
    var buffer: [32]u8 = undefined;
    const account: Account = .{ .id = 1 };
    const customer: Customer = .{ .id = 1 };
    _ = customer;
    // _ = try closeAccount(&buffer, customer); // compile error: expected Account, found Customer
    std.debug.print("{s}\n", .{try closeAccount(&buffer, account)});
}
