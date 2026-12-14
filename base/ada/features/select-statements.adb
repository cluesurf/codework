with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Select_Statements is
   use Ada.Strings.Unbounded;

   task Multiplexer is
      entry Ch_A (Message : String);
      entry Ch_B (Message : String);
      entry Fetch (Message : out Unbounded_String);
   end Multiplexer;

   task body Multiplexer is
      Selected : Unbounded_String := Null_Unbounded_String;
   begin
      select
         accept Ch_A (Message : String) do
            Selected := To_Unbounded_String (Message);
         end Ch_A;
      or
         accept Ch_B (Message : String) do
            Selected := To_Unbounded_String (Message);
         end Ch_B;
      end select;
      accept Fetch (Message : out Unbounded_String) do
         Message := Selected;
      end Fetch;
   end Multiplexer;

   Result : Unbounded_String;
begin
   Multiplexer.Ch_A ("readyA");
   Multiplexer.Fetch (Result);
   Ada.Text_IO.Put_Line (To_String (Result));
end Select_Statements;
