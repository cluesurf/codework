struct Counter {
    var count = 0

    func incrementCopy() -> Int {
        var copy = self
        copy.count += 1
        return copy.count
    }

    mutating func incrementInPlace() {
        count += 1
    }
}

var counter = Counter()
_ = counter.incrementCopy()
print(counter.count)
counter.incrementInPlace()
print(counter.count)
