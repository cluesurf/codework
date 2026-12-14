// Compile as a standalone static native binary with zero external shared libraries:
//   mk build --release --static hello.mk
//   file ./hello
export Main(sys: &System): WriteError!void {
    try sys.Print("Hello, Ada!\n")
}
