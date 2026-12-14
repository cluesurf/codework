let base: int = 10;

fn add_base(x: int) -> int {
    return x + base;
}

fn call_with_local_shadow() -> int {
    let base: int = 100;
    return add_base(5);
}

fn main() {
    print(call_with_local_shadow());
}
