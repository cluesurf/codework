-- Official Ada/SPARK Language Server: `ada_language_server` (ALS)
-- Hovering on Greet reports: function Greet (Name : String) return String
procedure Language_Server with SPARK_Mode => On is
   function Greet (Name : String) return String is
      ("Hello, " & Name & "!");

   Message : constant String := Greet ("Ada");
begin
   pragma Assert (Message = "Hello, Ada!");
end Language_Server;
