-- LiveCode manages arrays via copy-on-write value semantics without GC
function sumArray pValues
   local tTotal, tItem
   put 0 into tTotal
   repeat for each element tItem in pValues
      add tItem to tTotal
   end repeat
   return tTotal
end sumArray

function borrowThenMutate
   local tList, tSum
   put 10 into tList[1]; put 20 into tList[2]; put 30 into tList[3]
   put sumArray(tList) into tSum
   put 40 into tList[4]
   return tSum -- 60, no dangling pointers
end borrowThenMutate
