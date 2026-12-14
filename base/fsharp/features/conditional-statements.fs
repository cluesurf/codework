let recordSign n (log: ResizeArray<string>) =
    if n > 0 then
        log.Add("pos")
    elif n = 0 then
        log.Add("zero")
    else
        log.Add("neg")

let log = ResizeArray<string>()
recordSign 4 log
recordSign 0 log
recordSign -9 log
printfn "%A" (Seq.toList log)
