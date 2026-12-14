with Ada.Text_IO;

procedure Default_Arguments is
   function Greet
     (Name        : String;
      Punctuation : String := "!") return String
   is
   begin
      return "Hello, " & Name & Punctuation;
   end Greet;
begin
   Ada.Text_IO.Put_Line (Greet ("Ada"));
   Ada.Text_IO.Put_Line (Greet ("Ada", "?"));
end Default_Arguments;
