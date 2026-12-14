local
   proc {RunWithCleanup ShouldFail Log}
      try
         Log := {Append @Log ["open"]}
         if ShouldFail then
            raise cleanupError end
         end
      finally
         Log := {Append @Log ["closed"]}
      end
   end
   NormalLog = {NewCell nil}
   FailedLog = {NewCell nil}
in
   {RunWithCleanup false NormalLog}
   try
      {RunWithCleanup true FailedLog}
   catch cleanupError then
      skip
   end
   {System.show @NormalLog}
   {System.show @FailedLog}
end
