exception HttpError of code: int

let handleHttpStatus code =
    try
        raise (HttpError code)
    with
    | HttpError status when status = 404 -> "not found"

printfn "%s" (handleHttpStatus 404)
try
    printfn "%s" (handleHttpStatus 500)
with HttpError status ->
    printfn "propagated HttpError(%d)" status
