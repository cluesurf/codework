use std::mem::size_of_val;

fn main() {
    let small: i8 = 127;
    let port: u16 = 65535;
    let counter: i64 = 1_000_000_000_000;
    println!(
        "i8={}B({}) u16={}B({}) i64={}B({})",
        size_of_val(&small), small,
        size_of_val(&port), port,
        size_of_val(&counter), counter,
    );
}
