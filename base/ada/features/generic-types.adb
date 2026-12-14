with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Generic_Types is
   use Ada.Strings.Unbounded;

   generic
      type Element_Type is private;
      type Element_Array is array (Positive range <>) of Element_Type;
   function First_Or_Default
     (Items    : Element_Array;
      Fallback : Element_Type) return Element_Type;

   function First_Or_Default
     (Items    : Element_Array;
      Fallback : Element_Type) return Element_Type
   is
   begin
      if Items'Length = 0 then
         return Fallback;
      end if;
      return Items (Items'First);
   end First_Or_Default;

   type Int_Array is array (Positive range <>) of Integer;
   type Text_Array is array (Positive range <>) of Unbounded_String;

   function First_Int is new First_Or_Default (Integer, Int_Array);
   function First_Text is new First_Or_Default (Unbounded_String, Text_Array);

   Empty_Texts : constant Text_Array (1 .. 0) := (others => Null_Unbounded_String);
begin
   Ada.Text_IO.Put_Line (Integer'Image (First_Int ((10, 20), 0)));
   Ada.Text_IO.Put_Line
     (To_String (First_Text (Empty_Texts, To_Unbounded_String ("none"))));
end Generic_Types;
