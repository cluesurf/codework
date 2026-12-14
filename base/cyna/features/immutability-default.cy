fn main(): i32 {
    const base: i32 = 10;
    const next: i32 = base + 5;
    // base = 20; // compile error: immutable binding
    var counter: i32 = 0;
    counter = counter + 2;
    return if next == 15 && counter == 2 { 0 } else { 1 };
}
