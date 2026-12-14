with Ada.Text_IO;
with Interfaces;

procedure Monomorphization is
   use type Interfaces.Integer_32;
   use type Interfaces.IEEE_Float_64;

   generic
      type Value_Type is private;
      with function "+" (Left, Right : Value_Type) return Value_Type is <>;
   function Add_Pair (Left, Right : Value_Type) return Value_Type;

   function Add_Pair (Left, Right : Value_Type) return Value_Type is
   begin
      return Left + Right;
   end Add_Pair;

   function Add_Int32 is new Add_Pair (Interfaces.Integer_32);
   function Add_Float64 is new Add_Pair (Interfaces.IEEE_Float_64);

   Int_Sum   : constant Interfaces.Integer_32 := Add_Int32 (4, 7);
   Float_Sum : constant Interfaces.IEEE_Float_64 := Add_Float64 (1.5, 3.0);
begin
   Ada.Text_IO.Put_Line
     (Interfaces.Integer_32'Image (Int_Sum) &
      " bytes=" & Integer'Image (Interfaces.Integer_32'Size / 8));
   Ada.Text_IO.Put_Line
     (Interfaces.IEEE_Float_64'Image (Float_Sum) &
      " bytes=" & Integer'Image (Interfaces.IEEE_Float_64'Size / 8));
end Monomorphization;
