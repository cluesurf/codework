pragma Restrictions (No_Recursion);

-- Compute static worst-case stack usage with GNAT/SPARK:
--   gprbuild -P stack.gpr -cargs -fcallgraph-info=su
--   gnatstack -P stack.gpr
with Interfaces;
use type Interfaces.Unsigned_8;

procedure Static_Stack_Bound_Analysis with SPARK_Mode => On is
   type Byte_Buffer is array (Positive range <>) of Interfaces.Unsigned_8;

   function Filter_Sample (Seed : Interfaces.Unsigned_8) return Interfaces.Unsigned_8 is
      Scratch : constant Byte_Buffer (1 .. 32) := (others => Seed);
   begin
      return Scratch (1);
   end Filter_Sample;

   function Sensor_Step (Raw : Interfaces.Unsigned_8) return Interfaces.Unsigned_8 is
      Frame : constant Byte_Buffer (1 .. 64) := (others => Raw);
   begin
      return Filter_Sample (Frame (1));
   end Sensor_Step;
begin
   pragma Assert (Sensor_Step (7) = 7);
end Static_Stack_Bound_Analysis;
