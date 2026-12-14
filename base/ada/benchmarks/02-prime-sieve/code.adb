with Ada.Unchecked_Deallocation;

procedure Code
  (Limit_Val : Long_Long_Integer;
   Count     : out Long_Long_Integer;
   Last_P    : out Long_Long_Integer;
   Sum       : out Long_Long_Integer)
is
   type Bool_Array is array (Natural range <>) of Boolean;
   pragma Pack (Bool_Array);
   type Bool_Array_Access is access Bool_Array;

   procedure Free is new Ada.Unchecked_Deallocation (Bool_Array, Bool_Array_Access);

   N        : Natural;
   Is_Prime : Bool_Array_Access;
   P        : Natural;
   M        : Natural;
begin
   Count := 0;
   Last_P := 0;
   Sum := 0;

   if Limit_Val < 2 then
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

   Free (Is_Prime);
end Code;
