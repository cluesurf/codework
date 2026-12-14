#[allow(redundant_semicolons)]
fn sum_non_zero(items: &[i32]) -> i32 {
    let mut total = 0;
    for &item in items {
        if item == 0 {
            ;
        } else {
            total += item;
        }
    }
    total
}

fn main() {
    assert_eq!(sum_non_zero(&[0, 4, 0, 6]), 10);
    assert_eq!(sum_non_zero(&[0, 0]), 0);
    println!("{} {}", sum_non_zero(&[0, 4, 0, 6]), sum_non_zero(&[0, 0]));
}
