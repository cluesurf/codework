-- Ada Language Server (ada_language_server) provides hover signature
-- `function Greet (Name : String) return String` and go-to-definition over LSP.
with Ada.Text_IO;

procedure Language_Server is
   function Greet (Name : String) return String is
   begin
      return "Hello, " & Name & "!";
   end Greet;
begin
   Ada.Text_IO.Put_Line (Greet ("Ada"));
end Language_Server;
