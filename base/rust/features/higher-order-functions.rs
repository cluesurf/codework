fn apply_twice<F>(func: F, value: i32) -> i32
where
    F: Fn(i32) -> i32,
{
    func(func(value))
}

fn main() {
    let result = apply_twice(|x| x + 3, 4);
    println!("{result}");
}
