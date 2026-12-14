-- LiveCode values and objects use deterministic reference counting
function trackBufferLifetime
   local tFirst, tSecond, tLog
   put "alpha" into tFirst["label"]
   put tFirst into tSecond
   delete variable tFirst -- "alpha" stays alive via tSecond
   put "still-alive:" & tSecond["label"] & comma after tLog
   delete variable tSecond -- last reference released immediately
   put "released:alpha" after tLog
   return tLog
end trackBufferLifetime
