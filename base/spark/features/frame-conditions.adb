procedure Frame_Conditions with SPARK_Mode => On is
   type Point is record
      X : Integer;
      Y : Integer;
   end record;

   procedure Set_X (P : in out Point; V : Integer) with
      Global  => null,
      Depends => (P => (P, V)),
      Post    => P.X = V and then P.Y = P.Y'Old
   is
   begin
      P.X := V;
   end Set_X;

   P : Point := (X => 1, Y => 2);
   Q : Point := (X => 5, Y => 7);
begin
   Set_X (P, 9);
   pragma Assert (P.X = 9 and then Q.X = 5);
end Frame_Conditions;
