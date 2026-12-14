fn parse_port(raw: @ByteArray) -> Result<u16, ByteArray> {
    let mut total: u32 = 0;
    let mut index: usize = 0;
    while index < raw.len() {
        let byte = raw.at(index).unwrap();
        if byte < 48_u8 || byte > 57_u8 { return Result::Err("invalid port"); }
        let digit: u32 = (byte - 48_u8).into();
        total = total * 10 + digit;
        index += 1;
    };
    if total == 0 || total > 65535 { return Result::Err("out of range"); }
    Result::Ok(total.try_into().unwrap())
}

fn check_privileged(port: u16) -> Result<u16, ByteArray> {
    if port < 1024 { return Result::Err("privileged port"); }
    Result::Ok(port)
}

fn open_port(raw: @ByteArray) -> Result<u16, ByteArray> {
    let port = parse_port(raw)?;
    check_privileged(port)
}

fn main() {
    assert_eq!(open_port(@"8080"), Result::Ok(8080));
    assert_eq!(open_port(@"80"), Result::Err("privileged port"));
}
