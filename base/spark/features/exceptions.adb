procedure Exceptions is
   -- Workaround: SPARK forbids exception handlers in verified code, so a
   -- SPARK_Mode => Off Ada boundary catches exceptions raised on bad input.
   Invalid_Positive : exception;

   function Parse_Positive (Text : String) return Positive with
      SPARK_Mode => Off
   is
      Value : constant Integer := Integer'Value (Text);
   begin
      if Value <= 0 then
         raise Invalid_Positive;
      end if;
      return Value;
   end Parse_Positive;

   function Safe_Positive (Text : String) return Natural with
      SPARK_Mode => Off
   is
   begin
      return Parse_Positive (Text);
   exception
      when Invalid_Positive | Constraint_Error =>
         return 0;
   end Safe_Positive;
begin
   pragma Assert (Safe_Positive ("12") = 12);
   pragma Assert (Safe_Positive ("-4") = 0);
end Exceptions;
