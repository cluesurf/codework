procedure Iterator_Loops with SPARK_Mode => On is
   type Word_Entry is record
      Text   : String (1 .. 4);
      Length : Natural range 0 .. 4;
   end record;

   type Word_List is array (Positive range <>) of Word_Entry;

   function Total_Chars (Words : Word_List) return Natural with
      Pre => Words'Length <= 1_000
   is
      Total : Natural := 0;
   begin
      for Word of Words loop
         Total := Total + Word.Length;
      end loop;
      return Total;
   end Total_Chars;

   Words : constant Word_List :=
     ((Text => "ant ", Length => 3),
      (Text => "bear", Length => 4),
      (Text => "cat ", Length => 3));
   Empty : constant Word_List (1 .. 0) := (others => (Text => "    ", Length => 0));
begin
   pragma Assert (Total_Chars (Words) = 10);
   pragma Assert (Total_Chars (Empty) = 0);
end Iterator_Loops;
