type CounterMessage =
    | Increment
    | GetCount of AsyncReplyChannel<int>

let counter =
    MailboxProcessor.Start(fun inbox ->
        let rec loop count =
            async {
                let! message = inbox.Receive()
                match message with
                | Increment -> return! loop (count + 1)
                | GetCount reply ->
                    reply.Reply(count)
                    return! loop count
            }
        loop 0)

counter.Post(Increment)
counter.Post(Increment)
printfn "%d" (counter.PostAndReply(GetCount))
