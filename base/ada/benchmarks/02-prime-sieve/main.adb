with Ada.Command_Line;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Text_IO;
with Ada.Unchecked_Deallocation;

procedure Main is
   function Img (Value : Long_Long_Integer) return String is
   begin
      return Ada.Strings.Fixed.Trim (Long_Long_Integer'Image (Value), Ada.Strings.Left);
   end Img;

   type Bool_Array is array (Natural range <>) of Boolean;
   pragma Pack (Bool_Array);
   type Bool_Array_Access is access Bool_Array;

   procedure Free is new Ada.Unchecked_Deallocation (Bool_Array, Bool_Array_Access);

   Limit_Val : Long_Long_Integer := 1_000_000;
   N         : Natural;
   Is_Prime  : Bool_Array_Access;
   P         : Natural;
   M         : Natural;
   Count     : Long_Long_Integer := 0;
   Last_P    : Long_Long_Integer := 0;
   Sum       : Long_Long_Integer := 0;
begin
   if Ada.Command_Line.Argument_Count >= 1 then
      Limit_Val := Long_Long_Integer'Value (Ada.Command_Line.Argument (1));
   end if;

   if Limit_Val < 2 then
      Ada.Text_IO.Put_Line ("0 0 0");
      return;
   end if;

   N := Natural (Limit_Val);
   Is_Prime := new Bool_Array'(0 .. N => True);
   Is_Prime (0) := False;
   Is_Prime (1) := False;

   P := 2;
   while Long_Long_Integer (P) * Long_Long_Integer (P) <= Limit_Val loop
      if Is_Prime (P) then
         M := P * P;
         while M <= N loop
            Is_Prime (M) := False;
            exit when M > N - P;
            M := M + P;
         end loop;
      end if;
      P := P + 1;
   end loop;

   for I in 2 .. N loop
      if Is_Prime (I) then
         Count := Count + 1;
         Last_P := Long_Long_Integer (I);
         Sum := Sum + Long_Long_Integer (I);
      end if;
   end loop;

   Ada.Text_IO.Put_Line (Img (Count) & " " & Img (Last_P) & " " & Img (Sum));
   Free (Is_Prime);
end Main;
