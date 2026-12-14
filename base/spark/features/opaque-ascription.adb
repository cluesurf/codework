procedure Opaque_Ascription with SPARK_Mode => On is
   package Meters is
      type Distance is private;
      function Of_Int (Value : Integer) return Distance;
      function Add (Left, Right : Distance) return Distance;
      function To_Int (Value : Distance) return Integer;
   private
      type Distance is new Integer;
   end Meters;

   package body Meters is
      function Of_Int (Value : Integer) return Distance is (Distance (Value));
      function Add (Left, Right : Distance) return Distance is (Left + Right);
      function To_Int (Value : Distance) return Integer is (Integer (Value));
   end Meters;

   Total : constant Meters.Distance :=
     Meters.Add (Meters.Of_Int (3), Meters.Of_Int (4));
begin
   pragma Assert (Meters.To_Int (Total) = 7);
   -- Meters.Of_Int (3) + 4 fails to compile: Distance is opaque outside Meters.
end Opaque_Ascription;
