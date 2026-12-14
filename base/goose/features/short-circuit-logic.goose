var probeCount: i32 = 0;

fn safeDivides(divisor: i32, dividend: i32) -> bool {
    return divisor != 0 && (dividend % divisor == 0);
}

fn probeSideEffect() -> bool {
    probeCount = probeCount + 1;
    return true;
}

fn main() {
    let divides = safeDivides(0, 10);
    let skipped = true || probeSideEffect();
    print(divides, " ", skipped, " ", probeCount); // false true 0
}
