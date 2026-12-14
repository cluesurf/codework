function parsePositive pText
   local tNum
   put pText + 0 into tNum
   if tNum <= 0 then
      throw "non-positive input"
   end if
   return tNum
end parsePositive

function safeParsePositive pText
   try
      return parsePositive(pText)
   catch tError
      return 0
   end try
end safeParsePositive
