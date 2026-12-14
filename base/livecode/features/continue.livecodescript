function sumPositive
   local tItems, tItem, tTotal
   put "3,-1,4,-2,5" into tItems
   put 0 into tTotal
   repeat for each item tItem in tItems
      if tItem < 0 then next repeat
      add tItem to tTotal
   end repeat
   return tTotal -- 12
end sumPositive
