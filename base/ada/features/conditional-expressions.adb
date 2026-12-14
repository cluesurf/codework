with Ada.Text_IO;

procedure Conditional_Expressions is
   function Classify (Temp : Integer) return String is
      Tier : constant String :=
        (if Temp >= 30 then "hot"
         elsif Temp >= 15 then "mild"
         else "cold");
   begin
      return Tier;
   end Classify;
begin
   Ada.Text_IO.Put_Line (Classify (32));
   Ada.Text_IO.Put_Line (Classify (20));
   Ada.Text_IO.Put_Line (Classify (5));
end Conditional_Expressions;
