with Ada.Containers.Indefinite_Vectors;
with Ada.Text_IO;

procedure Iterator_Loops is
   package String_Vectors is new Ada.Containers.Indefinite_Vectors
     (Index_Type   => Natural,
      Element_Type => String);

   function Total_Chars (Words : String_Vectors.Vector) return Natural is
      Total : Natural := 0;
   begin
      for Word of Words loop
         Total := Total + Word'Length;
      end loop;
      return Total;
   end Total_Chars;

   Words : String_Vectors.Vector;
   Empty : String_Vectors.Vector;
begin
   Words.Append ("ant");
   Words.Append ("bear");
   Words.Append ("cat");
   Ada.Text_IO.Put_Line (Natural'Image (Total_Chars (Words)));
   Ada.Text_IO.Put_Line (Natural'Image (Total_Chars (Empty)));
end Iterator_Loops;
