fn main() {
    let base = 10;
    let add_base = |x: i64| x + base;

    let result = {
        let base = 100;
        let _shadow = base;
        add_base(5)
    };
    assert_eq!(result, 15);
}
