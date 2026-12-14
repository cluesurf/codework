procedure Digit_Separators with SPARK_Mode => On is
   One_Million : constant Integer := 1_000_000;
   Matches     : constant Boolean := One_Million = 1000000;
begin
   pragma Assert (Matches);
end Digit_Separators;
