procedure Definite_Assignment with SPARK_Mode => On is
   type Status_Buffer is record
      Text : String (1 .. 4);
      Last : Positive range 1 .. 4;
   end record;

   function Classify_Score (Score : Integer) return String is
      Status : Status_Buffer;
   begin
      if Score >= 50 then
         Status := (Text => "high", Last => 4);
      else
         Status := (Text => "low ", Last => 3);
      end if;
      -- Omitting the else branch fails SPARK flow analysis before this read.
      return Status.Text (1 .. Status.Last);
   end Classify_Score;
begin
   pragma Assert (Classify_Score (72) = "high");
   pragma Assert (Classify_Score (30) = "low");
end Definite_Assignment;
