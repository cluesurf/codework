with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Default_Field_Values is
   use Ada.Strings.Unbounded;

   type Server_Options is record
      Host : Unbounded_String := To_Unbounded_String ("localhost");
      Port : Positive := 8080;
      Tls  : Boolean := False;
   end record;

   Options  : constant Server_Options := (Port => 9000, others => <>);
   Port_Img : constant String :=
     Ada.Strings.Fixed.Trim (Positive'Image (Options.Port), Ada.Strings.Left);
begin
   Ada.Text_IO.Put_Line
     (To_String (Options.Host) &
      ":" & Port_Img &
      " tls=" & Boolean'Image (Options.Tls));
end Default_Field_Values;
