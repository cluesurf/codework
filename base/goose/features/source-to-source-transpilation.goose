// Transpile to readable C source: goose -c greet.goose -o greet.c
fn greet(name: u8[:]) -> u8[>..] {
    return "Hello, " + name + "!";
}

fn main() {
    print(greet("Ada")); // Hello, Ada!
}
