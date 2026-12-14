// Compile with zero OS or libc linkage:
// zig build-obj -target x86_64-freestanding -O ReleaseSmall mmio.zig
export fn add_mmio(left: u32, right: u32) callconv(.c) u32 {
    return left + right;
}
