fn append_value(list: &mut Vec<i32>, value: i32) {
    list.push(value);
}

fn main() {
    let mut items = vec![1, 2];
    append_value(&mut items, 9);
    println!("{items:?}");
}
