fn append_value(list: &mut Vec<i32>, value: i32) {
    list.push(value);
}

fn main() {
    let mut numbers = vec![1, 2];
    append_value(&mut numbers, 9);
    assert_eq!(numbers, vec![1, 2, 9]);
}
