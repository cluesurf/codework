interface Value {}

impl Value for string {}
impl Value for i64 {}

fn string_length_or_minus_one(value: &Value): i64 {
    if value is string {
        const text: string = value as string;
        return text.len();
    }
    return -1;
}

const label: string = "cyna";
const number: i64 = 42;
const ok_len: i64 = string_length_or_minus_one(&label);
const fail_len: i64 = string_length_or_minus_one(&number);
