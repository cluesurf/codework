pub fn add(first: i32, second: i32) -> i32 {
    first + second
}

#[cfg(test)]
mod tests {
    use super::add;

    #[test]
    fn adds_integers() {
        assert_eq!(add(2, 3), 5);
    }
}

#[kani::proof]
fn verify_add() {
    assert_eq!(add(2, 3), 5);
}
