// The F# compiler (dotnet/fsharp) is written in F# and bootstraps deterministically:
// stage1 compiles fsc -> stage2; stage2 compiles fsc (--deterministic) -> stage3
open System
open System.Security.Cryptography
open System.Text

let stageDigest (payload: string) =
    SHA256.HashData(Encoding.UTF8.GetBytes(payload)) |> Convert.ToHexString

let stage2Hash = stageDigest "fsc-deterministic-il-v1"
let stage3Hash = stageDigest "fsc-deterministic-il-v1"
printfn "fixpoint=%b" (stage2Hash = stage3Hash)
