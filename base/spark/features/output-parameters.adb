procedure Output_Parameters with SPARK_Mode => On is
   -- SPARK procedures assign every "out" parameter on all return paths.
   procedure Try_Parse_Port
     (Text    : String;
      Port    : out Natural;
      Success : out Boolean)
   is
      Acc : Natural := 0;
   begin
      if Text'Length = 0 or else Text'Length > 5 then
         Port := 0;
         Success := False;
         return;
      end if;
      for Ch of Text loop
         if Ch not in '0' .. '9' then
            Port := 0;
            Success := False;
            return;
         end if;
         Acc := Acc * 10 + (Character'Pos (Ch) - Character'Pos ('0'));
      end loop;
      Port := Acc;
      Success := True;
   end Try_Parse_Port;

   Parsed : Natural;
   Ok     : Boolean;
begin
   Try_Parse_Port ("8080", Parsed, Ok);
   pragma Assert (Ok and then Parsed = 8080);
   Try_Parse_Port ("abc", Parsed, Ok);
   pragma Assert (not Ok and then Parsed = 0);
end Output_Parameters;
