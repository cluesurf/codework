procedure Distinct_Wrappers with SPARK_Mode => On is
   type Celsius is new Float;
   type Fahrenheit is new Float;

   function Is_Boiling (Temp : Celsius) return Boolean is (Temp >= 100.0);

   Water_Boiling : constant Celsius := 100.0;
   Other_Scale   : constant Fahrenheit := 100.0;
   pragma Unreferenced (Other_Scale);
begin
   pragma Assert (Is_Boiling (Water_Boiling));
   -- Is_Boiling (Other_Scale) and Is_Boiling (Float'(100.0)) fail at compile time.
end Distinct_Wrappers;
