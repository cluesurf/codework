let args = CommandLine.arguments
let limit = args.count > 1 ? (Int(args[1]) ?? 1_000_000) : 1_000_000

if limit < 2 {
    print("0 0 0")
} else {
    var isPrime = [UInt8](repeating: 1, count: limit + 1)
    isPrime[0] = 0
    isPrime[1] = 0

    var p = 2
    while p <= limit / p {
        if isPrime[p] == 1 {
            var m = p * p
            while m <= limit {
                isPrime[m] = 0
                m += p
            }
        }
        p += 1
    }

    var count = 0
    var lastPrime = 0
    var sum: Int64 = 0
    for i in 2...limit {
        if isPrime[i] == 1 {
            count += 1
            lastPrime = i
            sum += Int64(i)
        }
    }

    print("\(count) \(lastPrime) \(sum)")
}
