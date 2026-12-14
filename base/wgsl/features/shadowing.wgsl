fn shadowChain() -> i32 {
    let value: f32 = 42.0;
    {
        let value: i32 = i32(value);
        {
            let value: i32 = value * 2;
            return value;
        }
    }
}
