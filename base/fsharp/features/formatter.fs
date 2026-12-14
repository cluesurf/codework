// Format F# source deterministically using Fantomas:
// dotnet tool run fantomas Program.fs
let greet (name: string) =
    $"Hello, {name}!"

printfn "%s" (greet "Ada")
