procedure Structural_Equality with SPARK_Mode => On is
   type Pair is array (1 .. 2) of Integer;

   type Node is record
      Label  : Character;
      Values : Pair;
   end record;

   First  : constant Node := (Label => 'a', Values => (1, 2));
   Second : constant Node := (Label => 'a', Values => (1, 2));
   Other  : constant Node := (Label => 'a', Values => (1, 3));
begin
   pragma Assert (First = Second);
   pragma Assert (First /= Other);
end Structural_Equality;
