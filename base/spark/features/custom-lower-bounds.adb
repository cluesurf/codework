procedure Custom_Lower_Bounds with SPARK_Mode => On is
   type Temp_Array is array (-2 .. 2) of Integer;

   Temps : constant Temp_Array :=
     (-2 => -10, -1 => -5, 0 => 0, 1 => 5, 2 => 10);

   function Sum_Extremes return Integer is (Temps (-2) + Temps (2));
begin
   pragma Assert (Temps (-2) = -10);
   pragma Assert (Sum_Extremes = 0);
end Custom_Lower_Bounds;
