pub fn add(first: i32, second: i32) -> i32 {
    first + second
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn adds_integers() {
        assert_eq!(add(2, 3), 5);
    }
}
