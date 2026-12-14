function checkFlags
   local tIsReady, tHasError, tCanRun, tBlocked
   put true into tIsReady
   put false into tHasError
   put (tIsReady and not tHasError) into tCanRun   -- true
   put (not tIsReady or tHasError) into tBlocked   -- false
   return tCanRun & "," & tBlocked
end checkFlags
