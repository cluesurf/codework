fn applyTwice<F>(func: F, value: i32) -> i32 {
    return func(func(value));
}

fn main() {
    let result = applyTwice(fn(x: i32) -> i32 { return x + 3; }, 4);
    print(result); // 10
}
