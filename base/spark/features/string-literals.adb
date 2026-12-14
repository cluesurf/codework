with Ada.Characters.Latin_1;

procedure String_Literals with SPARK_Mode => On is
   -- Double quotes are escaped by doubling; LF appends a line feed.
   Greeting : constant String :=
     "Hello, ""world""" & Ada.Characters.Latin_1.LF;
begin
   pragma Assert (Greeting'Length = 15);
   pragma Assert (Greeting (Greeting'Last) = Ada.Characters.Latin_1.LF);
end String_Literals;
