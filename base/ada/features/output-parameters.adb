with Ada.Text_IO;

procedure Output_Parameters is
   function Try_Parse_Port (Text : String; Port : out Natural) return Boolean is
   begin
      Port := Natural'Value (Text);
      return True;
   exception
      when Constraint_Error =>
         Port := 0;
         return False;
   end Try_Parse_Port;

   Parsed : Natural;
   Ok     : Boolean;
begin
   Ok := Try_Parse_Port ("8080", Parsed);
   Ada.Text_IO.Put_Line (Boolean'Image (Ok) & Natural'Image (Parsed));
   Ok := Try_Parse_Port ("abc", Parsed);
   Ada.Text_IO.Put_Line (Boolean'Image (Ok) & Natural'Image (Parsed));
end Output_Parameters;
