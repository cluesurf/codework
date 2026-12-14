const std = @import("std");

fn findInGrid(grid: []const []const i32, target: i32) struct { isize, isize } {
    var found_row: isize = -1;
    var found_column: isize = -1;
    outer: for (grid, 0..) |row, row_index| {
        for (row, 0..) |cell, column_index| {
            if (cell == target) {
                found_row = @intCast(row_index);
                found_column = @intCast(column_index);
                break :outer;
            }
        }
    }
    return .{ found_row, found_column };
}

pub fn main() void {
    const first_row = [_]i32{ 1, 2, 3 };
    const second_row = [_]i32{ 4, 5, 6 };
    const grid = [_][]const i32{ &first_row, &second_row };
    const hit = findInGrid(&grid, 5);
    const miss = findInGrid(&grid, 9);
    std.debug.print("({d}, {d}) ({d}, {d})\n", .{ hit[0], hit[1], miss[0], miss[1] });
}
