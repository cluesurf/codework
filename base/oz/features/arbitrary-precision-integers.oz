local
   fun {IntPow Base Exp Acc}
      if Exp == 0 then
         Acc
      elseif Exp mod 2 == 0 then
         {IntPow Base * Base Exp div 2 Acc}
      else
         {IntPow Base Exp - 1 Acc * Base}
      end
   end
   fun {Factorial N Acc}
      if N =< 1 then
         Acc
      else
         {Factorial N - 1 Acc * N}
      end
   end
in
   {System.show {IntPow 2 100 1}}
   {System.show {Factorial 30 1}}
end
