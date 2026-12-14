// Workspace solution (workspace.sln) with central Directory.Packages.props
// coordinating member projects math-lib and app-bin over one packages.lock.json.
module MathLib =
    let add left right = left + right

printfn "%d" (MathLib.add 2 3)
