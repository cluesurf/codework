local
   fun {Factorial N}
      if N == 0 then
         1
      else
         N * {Factorial N - 1}
      end
   end
in
   {System.show {Factorial 5}}
   {System.show {Factorial 0}}
end
