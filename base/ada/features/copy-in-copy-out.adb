with Ada.Text_IO;

procedure Copy_In_Copy_Out is
   type Score_Property is record
      Backing      : Integer := 0;
      Setter_Calls : Natural := 0;
   end record;

   function Get_Score (Prop : Score_Property) return Integer is
   begin
      return Prop.Backing;
   end Get_Score;

   procedure Set_Score (Prop : in out Score_Property; Value : Integer) is
   begin
      Prop.Backing := Value;
      Prop.Setter_Calls := Prop.Setter_Calls + 1;
   end Set_Score;

   -- Elementary in out parameters always use copy-in/copy-out in Ada (RM 6.2).
   procedure Clamp_And_Double (Value : in out Integer) is
   begin
      if Value > 10 then
         Value := 10;
      end if;
      Value := Value * 2;
   end Clamp_And_Double;

   procedure Update_Score (Prop : in out Score_Property) is
      Local_Copy : Integer := Get_Score (Prop);
   begin
      Clamp_And_Double (Local_Copy);
      Set_Score (Prop, Local_Copy);
   end Update_Score;

   First  : Score_Property := (Backing => 6, Setter_Calls => 0);
   Second : Score_Property := (Backing => 15, Setter_Calls => 0);
begin
   Update_Score (First);
   Update_Score (Second);
   Ada.Text_IO.Put_Line
     (Integer'Image (First.Backing) & " writes=" & Natural'Image (First.Setter_Calls));
   Ada.Text_IO.Put_Line
     (Integer'Image (Second.Backing) & " writes=" & Natural'Image (Second.Setter_Calls));
end Copy_In_Copy_Out;
