local
   fun {SumTo N Acc}
      if N == 0 then
         Acc
      else
         {SumTo N - 1 Acc + N}
      end
   end
in
   {System.show {SumTo 100000 0}}
end
