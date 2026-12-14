const std = @import("std");

const IntList = union(enum) {
    empty,
    cons: struct {
        head: i32,
        tail: *const IntList,
    },
};

fn sumList(list: IntList) i32 {
    return switch (list) {
        .empty => 0,
        .cons => |node| node.head + sumList(node.tail.*),
    };
}

pub fn main() void {
    const list_empty: IntList = .empty;
    const node_three: IntList = .{ .cons = .{ .head = 3, .tail = &list_empty } };
    const node_two: IntList = .{ .cons = .{ .head = 2, .tail = &node_three } };
    const node_one: IntList = .{ .cons = .{ .head = 1, .tail = &node_two } };
    std.debug.print("{d} {d}\n", .{ sumList(node_one), sumList(list_empty) });
}
