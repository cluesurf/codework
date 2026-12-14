local
   fun {SumSpawnedProducts}
      Stream
      ParentPort = {NewPort Stream}
   in
      thread {Send ParentPort 6 * 7} end
      thread {Send ParentPort 3 * 5} end
      case Stream of First | Second | _ then
         First + Second
      end
   end
in
   {System.show {SumSpawnedProducts}}
end
