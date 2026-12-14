const std = @import("std");

pub const MatrixSummary = struct {
    size: usize,
    trace: f64,
    sum: f64,
    c00: f64,
    cmid: f64,
    clast: f64,
};

pub fn multiplyMatrices(
    allocator: std.mem.Allocator,
    size: usize,
    left: []const f64,
    right: []const f64,
) !MatrixSummary {
    const count = size * size;
    const product = try allocator.alloc(f64, count);
    defer allocator.free(product);
    @memset(product, 0.0);

    for (0..size) |row| {
        const row_offset = row * size;
        for (0..size) |inner| {
            const scale = left[row_offset + inner];
            const right_offset = inner * size;
            for (0..size) |col| {
                product[row_offset + col] += scale * right[right_offset + col];
            }
        }
    }

    var trace: f64 = 0.0;
    for (0..size) |i| {
        trace += product[i * size + i];
    }

    var sum: f64 = 0.0;
    for (product) |val| {
        sum += val;
    }

    const mid = size / 2;
    return .{
        .size = size,
        .trace = trace,
        .sum = sum,
        .c00 = product[0],
        .cmid = product[mid * size + mid],
        .clast = product[count - 1],
    };
}
