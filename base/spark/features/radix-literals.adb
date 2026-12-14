procedure Radix_Literals with SPARK_Mode => On is
   Bin : constant Integer := 2#101010#;
   Oct : constant Integer := 8#52#;
   Hex : constant Integer := 16#2A#;
begin
   pragma Assert (Bin = 42);
   pragma Assert (Oct = 42);
   pragma Assert (Hex = 42);
   pragma Assert (Bin = Oct and then Oct = Hex);
end Radix_Literals;
