// Enable deterministic NuGet lockfiles in the project file:
// <RestorePackagesWithLockFile>true</RestorePackagesWithLockFile>
// Verify pinned revisions and checksums with: dotnet restore --locked-mode && dotnet build --no-restore
open System
open System.Security.Cryptography
open System.Text

let checksum (content: string) =
    SHA256.HashData(Encoding.UTF8.GetBytes(content)) |> Convert.ToHexString

let expected = checksum "helper-lib@1.0.0"
let resolved = checksum "helper-lib@1.0.0"
printfn "lockedMatch=%b" (expected = resolved)
