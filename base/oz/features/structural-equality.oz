local
   Left = node("a" [1 2])
   Right = node("a" [1 2])
   Other = node("a" [1 3])
in
   {System.show Left == Right}
   {System.show Left == Other}
end
