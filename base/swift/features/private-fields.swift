class SecretCounter {
    private var count = 0

    func next() -> Int {
        count += 1
        return count
    }
}

let counter = SecretCounter()
print(counter.next())
print(counter.next())
// print(counter.count) fails compilation: 'count' is inaccessible due to 'private'
