fn makeAdder(step: i32) -> fn(i32) -> i32 {
    return fn(x: i32) -> i32 {
        return x + step;
    };
}

fn main() {
    let addFive = makeAdder(5);
    print(addFive(7)); // 12
}
