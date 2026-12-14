const BASE: i32 = 10;

fn add_base(value: i32) -> i32 {
    value + BASE
}

fn call_with_local_shadow() -> i32 {
    const BASE: i32 = 100;
    let _local = BASE;
    add_base(5)
}

fn main() {
    assert_eq!(call_with_local_shadow(), 15);
}
