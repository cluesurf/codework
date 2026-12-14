local sBase = 10

function addBase pValue
   return pValue + sBase
end addBase

function caller
   local tBase
   put 100 into tBase
   return addBase(5) -- 15 (uses script-local sBase = 10)
end caller
