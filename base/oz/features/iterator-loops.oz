local
   fun {TotalChars Words}
      Total = {NewCell 0}
   in
      for Word in Words do
         Total := @Total + {Length Word}
      end
      @Total
   end
in
   {System.show {TotalChars ["ant" "bear" "cat"]}}
   {System.show {TotalChars nil}}
end
