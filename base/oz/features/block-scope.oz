local
   fun {BlockScopeDemo}
      Total = 10
      InnerTotal
   in
      local
         Total = 25
      in
         InnerTotal = Total
      end
      InnerTotal # Total
   end
in
   {System.show {BlockScopeDemo}}
end
