with Ada.Text_IO;

procedure Keyword_Delimited_Blocks is
   function Classify_Sign (N : Integer) return String is
   begin
      if N > 0 then
         return "positive";
      elsif N < 0 then
         return "negative";
      else
         return "zero";
      end if;
   end Classify_Sign;
begin
   Ada.Text_IO.Put_Line (Classify_Sign (5));
   Ada.Text_IO.Put_Line (Classify_Sign (-2));
   Ada.Text_IO.Put_Line (Classify_Sign (0));
end Keyword_Delimited_Blocks;
