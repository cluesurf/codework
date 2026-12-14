procedure Copy_In_Copy_Out with SPARK_Mode => On is
   type Score_Holder is record
      Score        : Integer := 0;
      Setter_Calls : Natural := 0;
   end record;

   procedure Clamp_And_Double (Value : in out Integer) with
      Pre  => Value in -10_000 .. 10_000,
      Post => Value = (if Value'Old > 10 then 20 else Value'Old * 2)
   is
   begin
      if Value > 10 then
         Value := 10;
      end if;
      Value := Value * 2;
   end Clamp_And_Double;

   procedure Update_Score (Holder : in out Score_Holder) with
      Pre => Holder.Score in -10_000 .. 10_000 and then Holder.Setter_Calls < Natural'Last
   is
      Copy : Integer := Holder.Score;
   begin
      Clamp_And_Double (Copy);
      Holder.Score := Copy;
      Holder.Setter_Calls := Holder.Setter_Calls + 1;
   end Update_Score;

   First  : Score_Holder := (Score => 6, Setter_Calls => 0);
   Second : Score_Holder := (Score => 15, Setter_Calls => 0);
begin
   Update_Score (First);
   Update_Score (Second);
   pragma Assert (First.Score = 12 and then First.Setter_Calls = 1);
   pragma Assert (Second.Score = 20 and then Second.Setter_Calls = 1);
end Copy_In_Copy_Out;
