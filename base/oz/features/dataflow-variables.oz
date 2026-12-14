local
   fun {RunDataflowBind Value}
      Result
      Computed
   in
      thread
         Computed = Result + 1
      end
      Result = Value
      {Wait Computed}
      Computed
   end
in
   {System.show {RunDataflowBind 41}}
end
