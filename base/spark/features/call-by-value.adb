procedure Call_By_Value with SPARK_Mode => On is
   -- Scalar "in" parameters are passed by copy; mutating a local copy leaves
   -- the caller's variable untouched.
   function Add_Ten_Locally (Amount : in Integer) return Integer with
      Pre  => Amount <= Integer'Last - 10,
      Post => Add_Ten_Locally'Result = Amount + 10
   is
      Local_Amount : Integer := Amount;
   begin
      Local_Amount := Local_Amount + 10;
      return Local_Amount;
   end Add_Ten_Locally;

   Price   : constant Integer := 50;
   Updated : constant Integer := Add_Ten_Locally (Price);
begin
   pragma Assert (Updated = 60 and then Price = 50);
   pragma Assert (Add_Ten_Locally (0) = 10);
end Call_By_Value;
