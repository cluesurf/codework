fn parse_port(text: @ByteArray) -> Result<u16, ByteArray> {
    if text.len() == 0 {
        return Result::Err("invalid port");
    }
    let mut total: u32 = 0;
    let mut index: usize = 0;
    while index < text.len() {
        let byte = text.at(index).unwrap();
        if byte < 48_u8 || byte > 57_u8 {
            return Result::Err("invalid port");
        }
        let digit: u32 = (byte - 48_u8).into();
        total = total * 10 + digit;
        if total > 65535 {
            return Result::Err("out of range");
        }
        index += 1;
    };
    if total == 0 {
        return Result::Err("out of range");
    }
    Result::Ok(total.try_into().unwrap())
}

fn main() {
    assert_eq!(parse_port(@"8080"), Result::Ok(8080));
    assert_eq!(parse_port(@"0"), Result::Err("out of range"));
    assert_eq!(parse_port(@"abc"), Result::Err("invalid port"));
}
