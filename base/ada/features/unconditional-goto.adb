with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Unconditional_Goto is
   use Ada.Strings.Unbounded;

   function Process (Ok_1, Ok_2 : Boolean) return String is
      Status : Unbounded_String := To_Unbounded_String ("ok");
   begin
      if not Ok_1 then
         Status := To_Unbounded_String ("err1");
         goto Cleanup;
      end if;
      if not Ok_2 then
         Status := To_Unbounded_String ("err2");
         goto Cleanup;
      end if;
   <<Cleanup>>
      Append (Status, "+cleaned");
      return To_String (Status);
   end Process;
begin
   Ada.Text_IO.Put_Line (Process (True, True));
   Ada.Text_IO.Put_Line (Process (False, True));
end Unconditional_Goto;
