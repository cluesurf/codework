local
   fun {StartEcho}
      Stream
      EchoPort = {NewPort Stream}
   in
      thread
         for Msg in Stream do
            case Msg of ping(ReplyTo) then
               {Send ReplyTo "pong"}
            end
         end
      end
      EchoPort
   end
   proc {SendPing TargetPort ReplyTo}
      {Send TargetPort ping(ReplyTo)}
   end
   Replies
   ReplyPort = {NewPort Replies}
   LocalEchoPort = {StartEcho}
   Ticket = {Connection.offerUnlimited LocalEchoPort}
   RemoteEchoPort = {Connection.take Ticket}
in
   {SendPing LocalEchoPort ReplyPort}
   {SendPing RemoteEchoPort ReplyPort}
   case Replies of LocalReply | RemoteReply | _ then
      {System.showInfo LocalReply}
      {System.showInfo RemoteReply}
   end
end
