procedure Prefix_Application with SPARK_Mode => On is
   function Compute_Scaled (A, B, C : Integer) return Integer is
      ("*" ("+" (A, B), C))
   with
      Pre  => A in -1_000 .. 1_000 and then B in -1_000 .. 1_000
              and then C in -1_000 .. 1_000,
      Post => Compute_Scaled'Result = (A + B) * C;
begin
   pragma Assert (Compute_Scaled (3, 4, 5) = 35);
   pragma Assert (Compute_Scaled (2, 6, 3) = 24);
end Prefix_Application;
