function circleArea pRadius
   return 3.141592653589793 * pRadius * pRadius
end circleArea

function floatProbe
   local tArea, tDivZeroStatus
   put circleArea(2.5) into tArea -- 19.634954084936208
   try
      get 1.0 / 0.0
   catch tError
      put "overflow" into tDivZeroStatus
   end try
   return tArea & "," & tDivZeroStatus
end floatProbe
