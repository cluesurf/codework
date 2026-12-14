namespace Csv

module Formatter =
    let format (values: string list) = String.concat "," values

namespace Tsv

module Formatter =
    let format (values: string list) = String.concat "\t" values

namespace App

module Main =
    [<EntryPoint>]
    let main _ =
        printfn "%s" (Csv.Formatter.format [ "a"; "b" ])
        printfn "%s" (Tsv.Formatter.format [ "a"; "b" ])
        0
