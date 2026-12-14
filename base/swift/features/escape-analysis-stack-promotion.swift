final class Pair {
    let left: Int
    let right: Int
    init(left: Int, right: Int) {
        self.left = left
        self.right = right
    }
}

func sumPair(_ a: Int, _ b: Int) -> Int {
    let local = Pair(left: a, right: b)
    return local.left + local.right
}

func escapePair(_ a: Int, _ b: Int) -> Pair {
    Pair(left: a, right: b)
}

let escaped = escapePair(4, 6)
print(sumPair(4, 6), escaped.left + escaped.right)
