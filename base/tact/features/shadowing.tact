fun shadowValue(): Int {
    let value: String = "42";
    if (value == "42") {
        let value: Int = 42;
        if (value > 0) {
            let value: Int = value * 2;
            return value;
        }
    }
    return 0;
}
