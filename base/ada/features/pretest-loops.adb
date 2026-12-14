with Ada.Text_IO;

procedure Pretest_Loops is
   function Halvings (N : Positive) return Natural is
      Value : Positive := N;
      Steps : Natural := 0;
   begin
      while Value > 1 loop
         Value := Value / 2;
         Steps := Steps + 1;
      end loop;
      return Steps;
   end Halvings;
begin
   Ada.Text_IO.Put_Line (Natural'Image (Halvings (16)));
   Ada.Text_IO.Put_Line (Natural'Image (Halvings (1)));
end Pretest_Loops;
