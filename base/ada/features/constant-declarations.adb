with Ada.Text_IO;

procedure Constant_Declarations is
   Max_Retries : constant := 3;

   function Total_Attempts (Extra : Integer) return Integer is
   begin
      return Max_Retries + Extra;
   end Total_Attempts;
begin
   Ada.Text_IO.Put_Line (Integer'Image (Total_Attempts (2)));
end Constant_Declarations;
