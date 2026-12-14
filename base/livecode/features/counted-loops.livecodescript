function sumOfSquares
   local tTotal, tIndex
   put 0 into tTotal
   repeat with tIndex = 1 to 5 step 1
      add tIndex * tIndex to tTotal
   end repeat
   return tTotal -- 55
end sumOfSquares
