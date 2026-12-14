procedure Totality_Checking with SPARK_Mode => On is
   type Int_List is array (Positive range <>) of Integer;

   function Length (Xs : Int_List) return Natural with
      Always_Terminates,
      Subprogram_Variant => (Decreases => Xs'Length),
      Post               => Length'Result = Xs'Length
   is
   begin
      if Xs'Length = 0 then
         return 0;
      else
         return 1 + Length (Xs (Xs'First + 1 .. Xs'Last));
      end if;
   end Length;

   Items : constant Int_List := (1, 2, 3);
begin
   pragma Assert (Length (Items) = 3);
end Totality_Checking;
