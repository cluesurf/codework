use prusti_contracts::*;

#[ensures(*left == old(*right))]
#[ensures(*right == old(*left))]
fn swap_values(left: &mut i32, right: &mut i32) {
    let saved = *left;
    *left = *right;
    *right = saved;
}

fn main() {
    let mut alpha = 10;
    let mut beta = 25;
    swap_values(&mut alpha, &mut beta);
    assert_eq!((alpha, beta), (25, 10));
}
