local
   fun {DrainMailbox}
      Stream
      Mailbox = {NewPort Stream}
      Result
   in
      thread
         case Stream
         of ("first" # A) | ("second" # B) | ("third" # C) | _ then
            Result = [A B C]
         end
      end
      {Send Mailbox "first" # 1}
      {Send Mailbox "second" # 2}
      {Send Mailbox "third" # 3}
      {Wait Result}
      Result
   end
in
   {System.show {DrainMailbox}}
end
