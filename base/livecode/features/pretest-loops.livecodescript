function halvings pNum
   local tCount
   put 0 into tCount
   repeat while pNum > 1
      put pNum div 2 into pNum
      add 1 to tCount
   end repeat
   return tCount -- returns 0 when pNum starts at 1
end halvings
