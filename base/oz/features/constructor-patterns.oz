local
   Pi = 3.141592653589793
   fun {ToFloat X}
      if {IsInt X} then {IntToFloat X} else X end
   end
   fun {Area Shape}
      case Shape
      of circle(R) then
         local RF = {ToFloat R} in
            Pi * RF * RF
         end
      [] rect(W H) then
         {ToFloat W} * {ToFloat H}
      end
   end
in
   {System.show {Area rect(3 4)}}
   {System.show {Area circle(2)}}
end
