fn addPair<T>(left: T, right: T) -> T {
    return left + right;
}

fn main() {
    let intSum: i32 = addPair(4, 7);
    let floatSum: f64 = addPair(1.5, 3.0);
    print(intSum, " size=", sizeof(i32));
    print(floatSum, " size=", sizeof(f64));
}
