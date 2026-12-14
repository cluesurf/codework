procedure Variable_Assignment with SPARK_Mode => On is
   function Update_Score return Integer with
      Post => Update_Score'Result = 40
   is
      Score : Integer := 10;
   begin
      Score := Score + 15;
      pragma Assert (Score = 25);
      Score := 40;
      return Score;
   end Update_Score;
begin
   pragma Assert (Update_Score = 40);
end Variable_Assignment;
