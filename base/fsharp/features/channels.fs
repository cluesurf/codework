open System.Threading.Channels
open System.Threading.Tasks

let roundTrip value =
    task {
        let channel = Channel.CreateUnbounded<int>()
        let producer = Task.Run(fun () -> channel.Writer.WriteAsync(value).AsTask())
        let! received = channel.Reader.ReadAsync()
        do! producer
        return received * 2
    }

printfn "%d" (roundTrip 21).Result
