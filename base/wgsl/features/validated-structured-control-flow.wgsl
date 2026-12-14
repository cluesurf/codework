fn structuredSum(limit: i32) -> i32 {
    var acc: i32 = 0;
    var i: i32 = 0;
    loop {
        if (i >= limit) {
            break;
        }
        if ((i % 2) == 0) {
            acc += i;
        }
        i += 1;
    }
    return acc;
}
