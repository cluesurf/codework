local
   proc {RecordSign N Log}
      if N > 0 then
         Log := {Append @Log ["pos"]}
      elseif N == 0 then
         Log := {Append @Log ["zero"]}
      else
         Log := {Append @Log ["neg"]}
      end
   end
   Log = {NewCell nil}
in
   {RecordSign 4 Log}
   {RecordSign 0 Log}
   {RecordSign ~9 Log}
   {System.show @Log}
end
