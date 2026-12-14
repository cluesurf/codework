let pairIdentity () =
    let id x = x
    (id 42, id "ok")

printfn "%A" (pairIdentity ())
