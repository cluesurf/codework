fn parse_pair(input: Option<i32>) -> i32 {
    let Some(value) = input else {
        return 0;
    };
    value * 2
}

fn main() {
    assert_eq!(parse_pair(Some(21)), 42);
    assert_eq!(parse_pair(None), 0);
}
