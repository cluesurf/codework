open System.Threading

type BoundedSlot<'T>() =
    let gate = obj ()
    let mutable item: 'T option = None

    member _.Put(value: 'T) =
        lock gate (fun () ->
            while item.IsSome do
                Monitor.Wait(gate) |> ignore
            item <- Some value
            Monitor.PulseAll(gate))

    member _.Take() =
        lock gate (fun () ->
            while item.IsNone do
                Monitor.Wait(gate) |> ignore
            let value = item.Value
            item <- None
            Monitor.PulseAll(gate)
            value)

let slot = BoundedSlot<int>()
let producer = Thread(fun () -> slot.Put(99))
producer.Start()
let received = slot.Take()
producer.Join()
printfn "%d" received
