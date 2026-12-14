command runWithCleanup pShouldFail, @pLog
   try
      put "open," after pLog
      if pShouldFail then
         throw "boom"
      end if
   finally
      put "closed" after pLog
   end try
end runWithCleanup
