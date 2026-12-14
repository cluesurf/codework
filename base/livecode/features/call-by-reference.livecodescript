command swapValues @pLeft, @pRight
   local tTemp
   put pLeft into tTemp
   put pRight into pLeft
   put tTemp into pRight
end swapValues

function runSwap
   local tAlpha, tBeta
   put 10 into tAlpha
   put 25 into tBeta
   swapValues tAlpha, tBeta
   return tAlpha & "," & tBeta -- "25,10"
end runSwap
