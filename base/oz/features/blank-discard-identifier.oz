local
   fun {SecondValue Pair}
      case Pair of _ # Second then
         Second
      end
   end
in
   {System.show {SecondValue 10 # 42}}
   {System.showInfo {SecondValue "skip" # "keep"}}
end
