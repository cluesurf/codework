procedure Enums with SPARK_Mode => On is
   type Traffic_Light is (Red, Yellow, Green);

   function Next_Light (Light : Traffic_Light) return Traffic_Light is
      (case Light is
          when Red    => Green,
          when Green  => Yellow,
          when Yellow => Red);
begin
   pragma Assert (Next_Light (Red) = Green);
   pragma Assert (Next_Light (Green) = Yellow);
   pragma Assert (Next_Light (Yellow) = Red);
end Enums;
