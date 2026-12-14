procedure Labeled_Exits with SPARK_Mode => On is
   type Matrix is array (Natural range <>, Natural range <>) of Integer;

   type Coord is record
      Row : Integer;
      Col : Integer;
   end record;

   function Find (Grid : Matrix; Target : Integer) return Coord is
      Result : Coord := (Row => -1, Col => -1);
   begin
      Outer :
      for Row in Grid'Range (1) loop
         for Col in Grid'Range (2) loop
            if Grid (Row, Col) = Target then
               Result := (Row => Row, Col => Col);
               exit Outer;
            end if;
         end loop;
      end loop Outer;
      return Result;
   end Find;

   Grid_A : constant Matrix (0 .. 1, 0 .. 2) := ((1, 2, 3), (4, 5, 6));
   Grid_B : constant Matrix (0 .. 1, 0 .. 1) := ((1, 2), (3, 4));
begin
   pragma Assert (Find (Grid_A, 5) = (Row => 1, Col => 1));
   pragma Assert (Find (Grid_B, 9) = (Row => -1, Col => -1));
end Labeled_Exits;
