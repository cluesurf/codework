fn parse_port(raw: @ByteArray) -> Result<u32, ByteArray> {
    if raw.len() == 0 {
        return Result::Err("invalid port");
    }
    let mut total: u32 = 0;
    let mut index: usize = 0;
    while index < raw.len() {
        let byte = raw.at(index).unwrap();
        if byte < 48_u8 || byte > 57_u8 {
            return Result::Err("invalid port");
        }
        let digit: u32 = (byte - 48_u8).into();
        total = total * 10 + digit;
        index += 1;
    };
    Result::Ok(total)
}

fn sum_ports(first: @ByteArray, second: @ByteArray) -> Result<u32, ByteArray> {
    let left = parse_port(first)?;
    let right = parse_port(second)?;
    Result::Ok(left + right)
}

fn main() {
    assert_eq!(sum_ports(@"8000", @"80"), Result::Ok(8080));
    assert_eq!(sum_ports(@"bad", @"80"), Result::Err("invalid port"));
}
