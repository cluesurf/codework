-- Hierarchical child packages split cleanly into separate compilation units
-- (gnatchop submodules.adb). Importing `with Math;` does not elaborate `Math.Test`.
package Math is
   function Square (X : Integer) return Integer;
end Math;

package body Math is
   function Square (X : Integer) return Integer is
   begin
      return X * X;
   end Square;
end Math;

package Math.Test is
   procedure Run;
end Math.Test;

with Ada.Text_IO;

package body Math.Test is
   procedure Run is
   begin
      pragma Assert (Square (5) = 25);
      Ada.Text_IO.Put_Line ("Math.Test passed");
   end Run;
end Math.Test;
