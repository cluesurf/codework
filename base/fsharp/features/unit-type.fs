let recordPing () : unit = ()

let verifyUnit () =
    let finished = recordPing ()
    finished = ()

printfn "%b" (verifyUnit ())
