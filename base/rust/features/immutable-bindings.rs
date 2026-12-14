fn main() {
    let port = 8080;
    let next_port = port + 1;
    // Reassigning `port = 9090;` is rejected at compile time (E0384).
    println!("{next_port}");
}
