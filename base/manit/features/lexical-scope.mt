const BASE: int = 10;

fn add_base(x: int) -> int {
    return x + BASE;
}

fn caller() -> int {
    let BASE = 100;
    return add_base(5);
}
