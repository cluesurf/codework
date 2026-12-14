fn main() {
    let bin = 0b101010;
    let oct = 0o52;
    let hex = 0x2A;
    println!("{} {} {} equal={}", bin, oct, hex, bin == oct && oct == hex);
}
