with Ada.Characters.Latin_1;
with Ada.Text_IO;

procedure String_Literals is
   -- Double quotes escape an embedded quote; Latin_1.LF appends a line feed.
   Greeting : constant String :=
     "Hello, ""world""" & Ada.Characters.Latin_1.LF;
begin
   pragma Assert (Greeting'Length = 15);
   Ada.Text_IO.Put (Greeting);
   Ada.Text_IO.Put_Line (Integer'Image (Greeting'Length));
end String_Literals;
