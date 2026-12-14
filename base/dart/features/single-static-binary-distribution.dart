// Bundle the AOT runtime and standard library into one standalone executable:
// dart compile exe hello.dart -o hello
// Inspect minimal OS library links with: otool -L ./hello (macOS) or ldd ./hello (Linux)
void main() {
  print('Hello, Ada!');
}
