procedure Array_Literals with SPARK_Mode => On is
   type Prime_Array is array (1 .. 5) of Positive;

   type Summary is record
      Length : Natural;
      First  : Positive;
      Last   : Positive;
   end record;

   function Inspect_Primes return Summary is
      Primes : constant Prime_Array := (2, 3, 5, 7, 11);
   begin
      return (Length => Primes'Length,
              First  => Primes (Primes'First),
              Last   => Primes (Primes'Last));
   end Inspect_Primes;

   Info : constant Summary := Inspect_Primes;
begin
   pragma Assert (Info = (Length => 5, First => 2, Last => 11));
end Array_Literals;
