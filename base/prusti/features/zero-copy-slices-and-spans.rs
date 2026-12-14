use std::ptr;

fn main() {
    let data = [10, 20, 30, 40, 50];
    let middle = &data[1..4];
    let total: i32 = middle.iter().sum();
    assert_eq!(total, 90);
    assert!(ptr::eq(&middle[0], &data[1]));
}
