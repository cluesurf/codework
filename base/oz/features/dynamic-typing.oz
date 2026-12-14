local
   fun {DynamicSequence}
      Slot = {NewCell 10}
      Sum
      Len
   in
      Sum = @Slot + 5
      Slot := "ten"
      Len = {Length @Slot}
      [Sum Len]
   end
in
   {System.show {DynamicSequence}}
end
