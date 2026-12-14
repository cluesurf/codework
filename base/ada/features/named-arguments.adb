with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Text_IO;

procedure Named_Arguments is
   function Connect
     (Host : String;
      Port : Positive;
      Tls  : Boolean) return String
   is
      Scheme   : constant String := (if Tls then "https" else "http");
      Port_Img : constant String :=
        Ada.Strings.Fixed.Trim (Positive'Image (Port), Ada.Strings.Left);
   begin
      return Scheme & "://" & Host & ":" & Port_Img;
   end Connect;
begin
   Ada.Text_IO.Put_Line
     (Connect (Tls => True, Port => 443, Host => "example.com"));
end Named_Arguments;
