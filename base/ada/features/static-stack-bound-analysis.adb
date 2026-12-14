-- Emit per-function static stack bounds: gnatmake -fstack-usage static_stack_bound_analysis.adb
-- Restrict recursion at compile time with pragma Restrictions (No_Recursion).
pragma Restrictions (No_Recursion);

with Ada.Text_IO;
with Interfaces;

procedure Static_Stack_Bound_Analysis is
   use type Interfaces.Unsigned_8;
   use type Interfaces.Unsigned_32;

   type Byte_Array is array (Natural range <>) of Interfaces.Unsigned_8;

   function Filter_Sample (Raw : Interfaces.Unsigned_32) return Interfaces.Unsigned_32 is
      Scratch : Byte_Array (0 .. 31);
      Total   : Interfaces.Unsigned_32 := 0;
   begin
      for Index in Scratch'Range loop
         Scratch (Index) := Interfaces.Unsigned_8 ((Raw + Interfaces.Unsigned_32 (Index)) mod 256);
         Total := Total + Interfaces.Unsigned_32 (Scratch (Index));
      end loop;
      return Total;
   end Filter_Sample;

   function Sensor_Step (Seed : Interfaces.Unsigned_32) return Interfaces.Unsigned_32 is
      Window : Byte_Array (0 .. 63);
      Total  : Interfaces.Unsigned_32 := 0;
   begin
      for Index in Window'Range loop
         Window (Index) := Interfaces.Unsigned_8 ((Seed xor Interfaces.Unsigned_32 (Index)) mod 256);
         Total := Total + Interfaces.Unsigned_32 (Window (Index));
      end loop;
      return Filter_Sample (Total);
   end Sensor_Step;
begin
   Ada.Text_IO.Put_Line (Interfaces.Unsigned_32'Image (Sensor_Step (7)));
end Static_Stack_Bound_Analysis;
