fn divides(a: i32, b: i32) -> bool {
    return (b % a) == 0;
}

fn checkDivisible() -> bool {
    let direct = (12 % 3) == 0;
    return direct && divides(3, 12);
}
