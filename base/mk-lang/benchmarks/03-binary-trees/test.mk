import "./code"

export Main(sys: &System): Error!void {
    var maxDepth: i64 = 14
    if sys.args.Len() > 1 {
        maxDepth = sys.ParseInt(sys.args[1]) catch 14
    }
    try RunBinaryTrees(sys, maxDepth)
}
