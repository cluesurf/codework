procedure Submodules with SPARK_Mode => On is
   package Math is
      function Square (X : Integer) return Integer is (X * X) with
         Pre => X in -10_000 .. 10_000;

      -- Nested submodule invoked independently of normal Math usage.
      package Test is
         procedure Run_Tests;
      end Test;
   end Math;

   package body Math is
      package body Test is
         procedure Run_Tests is
         begin
            pragma Assert (Square (5) = 25);
            pragma Assert (Square (-4) = 16);
         end Run_Tests;
      end Test;
   end Math;
begin
   pragma Assert (Math.Square (5) = 25);
   Math.Test.Run_Tests;
end Submodules;
