local
   fun lazy {Naturals N}
      N | {Naturals N + 1}
   end
   fun lazy {FilterEvens Xs}
      case Xs of X | Xr then
         if X mod 2 == 0 then
            X | {FilterEvens Xr}
         else
            {FilterEvens Xr}
         end
      end
   end
   fun {Take N Xs}
      if N == 0 then
         nil
      else
         case Xs of X | Xr then
            X | {Take N - 1 Xr}
         end
      end
   end
   fun {FirstEvenNaturals Count}
      {Take Count {FilterEvens {Naturals 1}}}
   end
in
   {System.show {FirstEvenNaturals 4}}
end
