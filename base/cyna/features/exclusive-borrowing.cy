fn append_value(list: &mut List<i32>, value: i32): void {
    list.push(value);
}

fn main(): i32 {
    var numbers: List<i32> = [1, 2, 3];
    append_value(&mut numbers, 9);
    return if numbers.len() == 4 && numbers[3] == 9 { 0 } else { 1 };
}
