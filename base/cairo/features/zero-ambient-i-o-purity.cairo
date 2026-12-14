// Cairo exposes no ambient clock, filesystem, network, or environment primitives.
mod pure_text {
    pub fn normalize_name(input: @ByteArray) -> ByteArray {
        let mut start: usize = 0;
        let mut end: usize = input.len();
        while start < end && input.at(start).unwrap() == 32_u8 {
            start += 1;
        };
        while end > start && input.at(end - 1).unwrap() == 32_u8 {
            end -= 1;
        };
        let mut output: ByteArray = "";
        let mut index = start;
        while index < end {
            let byte = input.at(index).unwrap();
            let lower = if byte >= 65_u8 && byte <= 90_u8 { byte + 32_u8 } else { byte };
            output.append_byte(lower);
            index += 1;
        };
        output
    }
}

fn main() {
    assert_eq!(pure_text::normalize_name(@" Ada "), "ada");
}
