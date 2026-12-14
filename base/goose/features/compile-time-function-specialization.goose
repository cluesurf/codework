fn powerFixed<const EXP: i32>(base: i64) -> i64 {
    var acc: i64 = 1;
    for _ in 0..EXP {
        acc = acc * base;
    }
    return acc;
}

fn main() {
    let a = powerFixed<3>(4);
    let b = powerFixed<5>(2);
    print(a, " ", b); // 64 32
}
