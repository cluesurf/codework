with Ada.Text_IO;
with Interfaces;

procedure Floating_Point_Numbers is
   use type Interfaces.IEEE_Float_64;

   function Circle_Area (Radius : Interfaces.IEEE_Float_64)
     return Interfaces.IEEE_Float_64
   is
   begin
      return 3.141592653589793 * Radius * Radius;
   end Circle_Area;

   One     : Interfaces.IEEE_Float_64 := 1.0;
   Zero    : Interfaces.IEEE_Float_64 := 0.0;
   Inf_Val : constant Interfaces.IEEE_Float_64 := One / Zero;
   Nan_Val : constant Interfaces.IEEE_Float_64 := Zero / Zero;
begin
   Ada.Text_IO.Put_Line (Interfaces.IEEE_Float_64'Image (Circle_Area (2.5)));
   Ada.Text_IO.Put_Line (Interfaces.IEEE_Float_64'Image (Inf_Val));
   Ada.Text_IO.Put_Line ("isNaN=" & Boolean'Image (Nan_Val /= Nan_Val));
end Floating_Point_Numbers;
