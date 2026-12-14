local
   fun {CircleArea Radius}
      3.141592653589793 * Radius * Radius
   end
   PosInf = 1.0 / 0.0
   NotANum = 0.0 / 0.0
   IsNan = (NotANum \= NotANum)
in
   {System.show {CircleArea 2.5}}
   {System.show PosInf}
   {System.show IsNan}
end
