procedure Keyword_Delimited_Blocks with SPARK_Mode => On is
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
   pragma Assert (Classify_Sign (5) = "positive");
   pragma Assert (Classify_Sign (-2) = "negative");
   pragma Assert (Classify_Sign (0) = "zero");
end Keyword_Delimited_Blocks;
