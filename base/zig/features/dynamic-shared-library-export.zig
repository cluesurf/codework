// Build shared library: zig build-lib -dynamic multiply.zig
export fn multiplyValues(left: i32, right: i32) callconv(.c) i32 {
    return left * right;
}
