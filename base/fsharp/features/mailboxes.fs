type MailboxCommand =
    | Entry of tag: string * value: int
    | Drain of AsyncReplyChannel<int list>

let worker =
    MailboxProcessor.Start(fun inbox ->
        let rec loop items =
            async {
                let! message = inbox.Receive()
                match message with
                | Entry (_, value) -> return! loop (value :: items)
                | Drain reply ->
                    reply.Reply(List.rev items)
                    return! loop []
            }
        loop [])

worker.Post(Entry ("first", 1))
worker.Post(Entry ("second", 2))
worker.Post(Entry ("third", 3))
printfn "%A" (worker.PostAndReply(Drain))
