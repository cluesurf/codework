local
   X Y Z
   MismatchStatus
in
   pair(X node(3 Y)) = pair(10 node(Z 20))
   {System.show bindings(x:X y:Y z:Z)}
   try
      pair(1 2) = pair(1 3)
      MismatchStatus = unified
   catch _ then
      MismatchStatus = failed
   end
   {System.show MismatchStatus}
end
