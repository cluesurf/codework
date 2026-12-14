fn power_fixed<const EXP: u32>(base: i64) -> i64 {
    let mut acc = 1;
    let mut i = 0;
    while i < EXP {
        acc *= base;
        i += 1;
    }
    acc
}

fn main() {
    println!("{} {}", power_fixed::<3>(4), power_fixed::<5>(2));
}
