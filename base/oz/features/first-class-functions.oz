local
   fun {AddOne X} X + 1 end
   fun {Square X} X * X end
   fun {ApplyAll Ops Value}
      {List.foldL Ops fun {$ Acc Fn} {Fn Acc} end Value}
   end
   Pipeline = [AddOne Square]
in
   {System.show {ApplyAll Pipeline 3}}
end
