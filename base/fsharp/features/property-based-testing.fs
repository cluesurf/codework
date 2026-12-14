// Run 100 generated trials with automatic shrinking via FsCheck:
// dotnet test
open FsCheck

let reverseInvolutive (values: int list) =
    List.rev (List.rev values) = values

let configuration = { Config.QuickThrowOnFailure with MaxTest = 100 }
Check.One(configuration, reverseInvolutive)
