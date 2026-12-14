function classifySign pNum
   if pNum > 0 then
      return "positive"
   else if pNum < 0 then
      return "negative"
   else
      return "zero"
   end if
end classifySign
