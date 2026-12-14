extern "C" fn add_integers(left: i32, right: i32) -> i32 {
    left + right
}

fn invoke_c_abi(f: extern "C" fn(i32, i32) -> i32, a: i32, b: i32) -> i32 {
    f(a, b)
}

fn main() {
    println!("{}", invoke_c_abi(add_integers, 19, 23));
}
