with Interfaces;
use type Interfaces.Integer_32;
use type Interfaces.IEEE_Float_64;

procedure Monomorphization with SPARK_Mode => On is
   generic
      type Num_Type is private;
      with function "+" (Left, Right : Num_Type) return Num_Type is <>;
   function Add_Pair (Left, Right : Num_Type) return Num_Type;

   function Add_Pair (Left, Right : Num_Type) return Num_Type is
   begin
      return Left + Right;
   end Add_Pair;

   function Add_I32 is new Add_Pair (Interfaces.Integer_32);
   function Add_F64 is new Add_Pair (Interfaces.IEEE_Float_64);
begin
   pragma Assert (Add_I32 (4, 7) = 11);
   pragma Assert (Interfaces.Integer_32'Size / 8 = 4);
   pragma Assert (Add_F64 (1.5, 3.0) = 4.5);
   pragma Assert (Interfaces.IEEE_Float_64'Size / 8 = 8);
end Monomorphization;
