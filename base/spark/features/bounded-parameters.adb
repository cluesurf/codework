with Ada.Strings.Bounded;

procedure Bounded_Parameters with SPARK_Mode => On is
   generic
      type Element_Type is private;
      with function "<" (Left, Right : Element_Type) return Boolean is <>;
   function Largest (First, Second : Element_Type) return Element_Type;

   function Largest (First, Second : Element_Type) return Element_Type is
   begin
      return (if First < Second then Second else First);
   end Largest;

   package Words is new Ada.Strings.Bounded.Generic_Bounded_Length (Max => 8);
   type Token is null record;
   pragma Unreferenced (Token);

   function Largest_Int is new Largest (Integer);
   function Largest_Word is new Largest (Words.Bounded_String, Words."<");
   -- Instantiating Largest (Token) fails at compile time: no "<" for Token.
   Apple : constant Words.Bounded_String := Words.To_Bounded_String ("apple");
   Pear  : constant Words.Bounded_String := Words.To_Bounded_String ("pear");
begin
   pragma Assert (Largest_Int (7, 12) = 12);
   pragma Assert (Words.To_String (Largest_Word (Apple, Pear)) = "pear");
end Bounded_Parameters;
