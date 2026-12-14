const std = @import("std");

pub fn main() void {
    const left: f16 = 1.5;
    const right: f16 = 2.25;
    const sum: f16 = left + right;
    const quantized: f16 = 1000.5;
    std.debug.print("size={d} sum={d:.2} quant={d:.1}\n", .{
        @sizeOf(f16),
        @as(f32, sum),
        @as(f32, quantized),
    });
}
