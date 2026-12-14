with Ada.Text_IO;

procedure Distinct_Wrappers is
   type Celsius is new Float;
   type Fahrenheit is new Float;

   function Is_Boiling (Temp : Celsius) return Boolean is
   begin
      return Temp >= 100.0;
   end Is_Boiling;

   Boiling_C : constant Celsius := 100.0;
   Sample_F  : constant Fahrenheit := 100.0;
   Raw_Float : constant Float := 100.0;
   pragma Unreferenced (Sample_F, Raw_Float);
begin
   -- Is_Boiling (Sample_F) and Is_Boiling (Raw_Float) are compile-time type errors.
   Ada.Text_IO.Put_Line (Boolean'Image (Is_Boiling (Boiling_C)));
end Distinct_Wrappers;
