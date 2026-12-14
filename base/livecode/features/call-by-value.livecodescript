function addTenLocally pAmount
   add 10 to pAmount
   return pAmount
end addTenLocally

function testPrice
   local tPrice, tUpdated
   put 50 into tPrice
   put addTenLocally(tPrice) into tUpdated
   return tUpdated & "," & tPrice -- "60,50"
end testPrice
