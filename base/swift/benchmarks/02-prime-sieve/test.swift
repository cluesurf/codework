@main
struct Main {
    static func main() {
        let args = CommandLine.arguments
        let limit = args.count > 1 ? (Int(args[1]) ?? 1_000_000) : 1_000_000
        let result = sieve(limit: limit)
        print("\(result.count) \(result.lastPrime) \(result.sum)")
    }
}
