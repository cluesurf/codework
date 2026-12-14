let httpLabel code =
    match code with
    | 200 -> "ok"
    | 404 -> "not_found"
    | 500 -> "server_error"
    | _ -> "other"

printfn "%s" (httpLabel 200)
printfn "%s" (httpLabel 404)
printfn "%s" (httpLabel 418)
