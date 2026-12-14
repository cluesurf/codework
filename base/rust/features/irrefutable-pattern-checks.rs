fn main() {
    let pair = (2, 5);
    let (x, y) = pair;
    // `let Some(v) = Some(1);` is rejected at compile time (E0005: refutable pattern).
    println!("x={x} y={y}");
}
