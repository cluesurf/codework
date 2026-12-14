import c;

extern fn abs(value: i32) -> i32;

fn main() {
    let a = abs(-42);
    let b = abs(17);
    print(a, " ", b); // 42 17
}
