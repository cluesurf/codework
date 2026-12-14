type Status =
    | Ready
    | Busy
    member this.Label =
        match this with
        | Ready -> "ready"
        | Busy -> "busy"

let describe (status: Status) = status.Label
let describeAll (statuses: Status list) = statuses |> List.map _.Label

printfn "%s" (describe Ready)
printfn "%A" (describeAll [ Ready; Busy ])
