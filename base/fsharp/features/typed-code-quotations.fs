open Microsoft.FSharp.Quotations
open Microsoft.FSharp.Quotations.Patterns

let topOperator (expr: Expr<int>) =
    match expr with
    | Call (_, methodInfo, _) -> methodInfo.Name
    | _ -> "other"

let rec evaluate (expr: Expr) : int =
    match expr with
    | Value (value, _) -> unbox<int> value
    | Call (_, methodInfo, [ left; right ]) ->
        match methodInfo.Name with
        | "op_Addition" -> evaluate left + evaluate right
        | "op_Multiply" -> evaluate left * evaluate right
        | name -> failwith $"Unsupported operator: {name}"
    | _ -> failwith "Unsupported expression"

let expr: Expr<int> = <@ 2 + 3 * 4 @>
printfn "%s" (topOperator expr)
printfn "%d" (evaluate expr)
