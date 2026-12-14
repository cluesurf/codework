local
   ComputeCount = {NewCell 0}
   fun lazy {ComputeScore}
      ComputeCount := @ComputeCount + 1
      21
   end
   fun {AddSelf LazyValue}
      LazyValue + LazyValue
   end
   fun {IgnoreFirst _ Fallback}
      Fallback
   end
   Ignored = {IgnoreFirst {ComputeScore} 9}
   CountAfterIgnore = @ComputeCount
   Doubled = {AddSelf {ComputeScore}}
   CountAfterAdd = @ComputeCount
in
   {System.show Ignored # CountAfterIgnore}
   {System.show Doubled # CountAfterAdd}
end
