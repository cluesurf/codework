// Closed-world Native AOT compilation producing a self-contained binary:
// dotnet publish -c Release -p:PublishAot=true
[<EntryPoint>]
let main _args =
    printfn "Hello, Ada!"
    0
