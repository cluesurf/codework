struct Pair {
    first: i32,
    second: i32,
}

fn secondValue(pair: Pair) -> i32 {
    _ = pair.first;
    return pair.second;
}
