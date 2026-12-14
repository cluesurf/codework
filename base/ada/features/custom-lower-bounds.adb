with Ada.Text_IO;

procedure Custom_Lower_Bounds is
   type Temp_Table is array (-2 .. 2) of Integer;

   function Sum_Extremes return Integer is
      Temps : constant Temp_Table := (-10, -5, 0, 5, 10);
   begin
      return Temps (-2) + Temps (2);
   end Sum_Extremes;
begin
   Ada.Text_IO.Put_Line (Integer'Image (Sum_Extremes));
end Custom_Lower_Bounds;
