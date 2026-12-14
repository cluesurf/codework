function inspectDynamicSlot
   local tSlot, tSum, tLen
   put 10 into tSlot
   put tSlot + 5 into tSum
   put "ten" into tSlot
   put the length of tSlot into tLen
   return tSum & "," & tLen -- "15,3"
end inspectDynamicSlot
