let base = 10;

fn addBase(x: i32) -> i32 {
    return x + base;
}

fn caller() -> i32 {
    let base = 100;
    return addBase(5);
}

fn main() {
    print(caller()); // 15
}
