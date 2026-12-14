// Static binary build: goose build --static hello.goose -o hello
// Inspect dependencies: file hello && ldd hello
fn main() {
    print("Hello, Ada!");
}
