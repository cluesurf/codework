local
   Left = ready
   Right = ready
   Other = paused
   SameIdentity = (Left == Right)
   DifferentIdentity = (Left == Other)
in
   {System.show SameIdentity}
   {System.show DifferentIdentity}
end
