open System
open System.Globalization
open System.Text

[<AllowNullLiteral>]
type TreeNode(left: TreeNode, right: TreeNode) =
    member _.Left = left
    member _.Right = right

let rec makeTree (depth: int) : TreeNode =
    if depth <= 0 then
        TreeNode(null, null)
    else
        TreeNode(makeTree (depth - 1), makeTree (depth - 1))

let rec checkTree (node: TreeNode) : int =
    if isNull node.Left then
        1
    else
        1 + checkTree node.Left + checkTree node.Right

[<EntryPoint>]
let main argv =
    let minDepth = 4
    let requestedDepth =
        if argv.Length >= 1 then
            Int32.Parse(argv.[0], CultureInfo.InvariantCulture)
        else
            14
    let maxDepth = Math.Max(minDepth + 2, requestedDepth)
    let stretchDepth = maxDepth + 1

    let sb = StringBuilder()
    sb.Append("stretch tree of depth ").Append(stretchDepth)
      .Append("\t check: ").Append(checkTree (makeTree stretchDepth)).Append('\n') |> ignore

    let longLivedTree = makeTree maxDepth

    let mutable depth = minDepth
    while depth <= maxDepth do
        let iterations = 1 <<< (maxDepth - depth + minDepth)
        let mutable check = 0
        for _ = 1 to iterations do
            check <- check + checkTree (makeTree depth)
        sb.Append(iterations).Append("\t trees of depth ").Append(depth)
          .Append("\t check: ").Append(check).Append('\n') |> ignore
        depth <- depth + 2

    sb.Append("long lived tree of depth ").Append(maxDepth)
      .Append("\t check: ").Append(checkTree longLivedTree) |> ignore

    Console.WriteLine(sb.ToString())
    0
