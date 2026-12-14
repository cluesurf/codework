function firstEven pNums
   local tItem
   repeat for each item tItem in pNums
      if tItem mod 2 = 0 then
         return tItem
      end if
   end repeat
   return -1
end firstEven
