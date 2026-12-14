// Compile to WebAssembly:
// zig build-exe -target wasm32-freestanding -O ReleaseSmall -fno-entry --export=add add.zig
export fn add(left: i32, right: i32) i32 {
    return left + right;
}
