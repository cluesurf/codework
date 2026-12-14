let saveRecord id : Result<bool, string> =
    if id > 0 then Ok true else Error "invalid id"

// Calling `saveRecord 1` without binding or ignoring emits compiler warning FS0020.
let status = saveRecord 1
printfn "%A" status
