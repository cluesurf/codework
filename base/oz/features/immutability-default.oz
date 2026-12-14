local
   Base = 10
   Next = Base + 5
   Count = {NewCell 0}
in
   Count := @Count + 1
   Count := @Count + 1
   {System.show Base}
   {System.show Next}
   {System.show @Count}
end
