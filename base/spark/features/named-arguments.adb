procedure Named_Arguments with SPARK_Mode => On is
   function Port_Text (Port : Positive) return String is
      Raw : constant String := Positive'Image (Port);
   begin
      return Raw (Raw'First + 1 .. Raw'Last);
   end Port_Text;

   function Connect
     (Host : String;
      Port : Positive;
      TLS  : Boolean) return String
   is
      Scheme : constant String := (if TLS then "https" else "http");
   begin
      return Scheme & "://" & Host & ":" & Port_Text (Port);
   end Connect;

   Url : constant String :=
     Connect (TLS => True, Port => 443, Host => "example.com");
begin
   pragma Assert (Url = "https://example.com:443");
end Named_Arguments;
