const std = @import("std");

const Book = struct {
    title: []const u8,
    pages: u32,
};

fn formatBook(buffer: []u8, book: Book) ![]const u8 {
    return std.fmt.bufPrint(buffer, "{s} ({d} pages)", .{ book.title, book.pages });
}

pub fn main() !void {
    const book: Book = .{ .title = "SICP", .pages = 657 };
    var buffer: [64]u8 = undefined;
    std.debug.print("{s}\n", .{try formatBook(&buffer, book)});
}
