procedure Generic_Types with SPARK_Mode => On is
   generic
      type Element_Type is private;
      type Item_Array is array (Positive range <>) of Element_Type;
   function First_Or_Default
     (Items    : Item_Array;
      Fallback : Element_Type) return Element_Type;

   function First_Or_Default
     (Items    : Item_Array;
      Fallback : Element_Type) return Element_Type is
   begin
      return (if Items'Length > 0 then Items (Items'First) else Fallback);
   end First_Or_Default;

   type Int_Array is array (Positive range <>) of Integer;
   subtype Label is String (1 .. 4);
   type Label_Array is array (Positive range <>) of Label;

   function First_Int is new First_Or_Default (Integer, Int_Array);
   function First_Label is new First_Or_Default (Label, Label_Array);

   Nums  : constant Int_Array := (10, 20);
   Empty : constant Label_Array (1 .. 0) := (others => "    ");
begin
   pragma Assert (First_Int (Nums, 0) = 10);
   pragma Assert (First_Label (Empty, "none") = "none");
end Generic_Types;
