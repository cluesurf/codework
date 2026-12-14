procedure Checked_Arithmetic with SPARK_Mode => On is
   subtype U8 is Integer range 0 .. 255;

   type Checked_U8 (Ok : Boolean := False) is record
      case Ok is
         when True  => Value : U8;
         when False => null;
      end case;
   end record;

   function Checked_Add (A, B : U8) return Checked_U8 is
   begin
      if A <= U8'Last - B then
         return (Ok => True, Value => A + B);
      else
         return (Ok => False);
      end if;
   end Checked_Add;

   Valid    : constant Checked_U8 := Checked_Add (200, 50);
   Overflow : constant Checked_U8 := Checked_Add (250, 10);
begin
   pragma Assert (Valid.Ok and then Valid.Value = 250);
   pragma Assert (not Overflow.Ok);
end Checked_Arithmetic;
