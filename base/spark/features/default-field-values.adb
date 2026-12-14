procedure Default_Field_Values with SPARK_Mode => On is
   type Server_Options is record
      Host : String (1 .. 9) := "localhost";
      Port : Positive := 8080;
      TLS  : Boolean := False;
   end record;

   Options : constant Server_Options := (Port => 9000, others => <>);
begin
   pragma Assert (Options.Host = "localhost");
   pragma Assert (Options.Port = 9000);
   pragma Assert (not Options.TLS);
end Default_Field_Values;
