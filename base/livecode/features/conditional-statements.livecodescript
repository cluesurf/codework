command recordSign pNum, @pLog
   if pNum > 0 then
      put "pos" & comma after pLog
   else if pNum = 0 then
      put "zero" & comma after pLog
   else
      put "neg" & comma after pLog
   end if
end recordSign
