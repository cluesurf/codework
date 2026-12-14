fn main() {
    let base = 10;
    let add_base = |x: i32| x + base;

    let caller = || {
        let _base = 100;
        add_base(5)
    };
    println!("{}", caller());
}
