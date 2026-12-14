@main
struct Main {
    static func main() {
        let args = CommandLine.arguments
        let requestedDepth = args.count > 1 ? (Int(args[1]) ?? 14) : 14
        let minDepth = 4
        let maxDepth = max(minDepth + 2, requestedDepth)
        let stretchDepth = maxDepth + 1

        do {
            let stretchTree = makeTree(stretchDepth)
            print("stretch tree of depth \(stretchDepth)\t check: \(checkTree(stretchTree))")
        }

        let longLivedTree = makeTree(maxDepth)

        var depth = minDepth
        while depth <= maxDepth {
            let iterations = 1 << (maxDepth - depth + minDepth)
            let total = checkDepth(depth: depth, iterations: iterations)
            print("\(iterations)\t trees of depth \(depth)\t check: \(total)")
            depth += 2
        }

        print("long lived tree of depth \(maxDepth)\t check: \(checkTree(longLivedTree))")
    }
}
