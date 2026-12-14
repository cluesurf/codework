// Transpile typed F# into readable JavaScript modules using Fable:
// dotnet fable Program.fs --outDir dist && node dist/Program.js
let greet (name: string) : string =
    $"Hello, {name}!"

printfn "%s" (greet "Ada")
