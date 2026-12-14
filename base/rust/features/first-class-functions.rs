fn add_one(value: i32) -> i32 {
    value + 1
}

fn square(value: i32) -> i32 {
    value * value
}

fn apply_all(operations: &[fn(i32) -> i32], initial: i32) -> i32 {
    operations.iter().fold(initial, |accumulator, function| function(accumulator))
}

fn main() {
    let pipeline: Vec<fn(i32) -> i32> = vec![add_one, square];
    let result = apply_all(&pipeline, 3);
    assert_eq!(result, 16);
    println!("{result}");
}
