procedure Unused_Binding_Diagnostics with SPARK_Mode => On is
   -- GNATprove flow analysis and GNAT (-gnatwu) flag unread locals unless
   -- explicitly marked with pragma Unreferenced.
   function Compute_Area (Width, Height : Natural) return Natural with
      Pre  => Width <= 10_000 and then Height <= 10_000,
      Post => Compute_Area'Result = Width * Height
   is
      Extra : constant Natural := Width + Height;
      pragma Unreferenced (Extra);
   begin
      return Width * Height;
   end Compute_Area;
begin
   pragma Assert (Compute_Area (4, 5) = 20);
end Unused_Binding_Diagnostics;
