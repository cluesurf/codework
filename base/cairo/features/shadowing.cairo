fn parse_uint(text: @ByteArray) -> u32 {
    let mut total: u32 = 0;
    let mut index: usize = 0;
    while index < text.len() {
        let digit: u32 = (text.at(index).unwrap() - 48_u8).into();
        total = total * 10 + digit;
        index += 1;
    };
    total
}

fn main() {
    let value: ByteArray = "42";
    let value: u32 = parse_uint(@value);
    let value: u32 = value * 2;

    assert_eq!(value, 84);
}
