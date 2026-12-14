fn sum_pair(a: int, b: int) -> int {
    let left = a + 1
    let right = b + 1
    return left + right
}

fn main() {
    print(sum_pair(3, 4))
    print(sum_pair(0, 0))
}
