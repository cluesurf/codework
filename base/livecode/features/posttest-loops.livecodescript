function countDigits pNum
   local tDigits
   put 0 into tDigits
   repeat
      add 1 to tDigits
      put pNum div 10 into pNum
      if pNum = 0 then exit repeat
   end repeat
   return tDigits -- returns 1 when pNum starts at 0
end countDigits
