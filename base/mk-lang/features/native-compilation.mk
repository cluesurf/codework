// Build a standalone LLVM native executable:
//   mk build hello.mk
//   ./hello
export Main(sys: &System): WriteError!void {
    try sys.Print("Hello, Ada!\n")
}
