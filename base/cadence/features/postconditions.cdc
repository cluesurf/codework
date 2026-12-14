access(all) fun absVal(_ x: Int): Int {
    post {
        result >= 0 && (result == x || result == -x): "invalid absolute value"
    }
    return x < 0 ? -x : x
}

access(all) fun main(): [Int] {
    return [absVal(-7), absVal(4)]
}
