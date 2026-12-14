fn countDigits(start: i32) -> i32 {
    var n: i32 = start;
    var digits: i32 = 0;
    loop {
        n = n / 10;
        digits += 1;
        continuing {
            break if n == 0;
        }
    }
    return digits;
}
