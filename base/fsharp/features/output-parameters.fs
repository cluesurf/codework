open System
open System.Runtime.InteropServices

type PortParser =
    static member TryParsePort(text: string, [<Out>] port: byref<int>) =
        match Int32.TryParse(text) with
        | true, parsed ->
            port <- parsed
            true
        | false, _ ->
            port <- 0
            false

let mutable port = 0
let okValid = PortParser.TryParsePort("8080", &port)
printfn "%b %d" okValid port
let okInvalid = PortParser.TryParsePort("abc", &port)
printfn "%b %d" okInvalid port
