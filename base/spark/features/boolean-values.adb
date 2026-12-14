procedure Boolean_Values with SPARK_Mode => On is
   Is_Ready  : constant Boolean := True;
   Has_Error : constant Boolean := False;

   Can_Start : constant Boolean := Is_Ready and then not Has_Error;
   Blocked   : constant Boolean := (not Is_Ready) or else Has_Error;
   Compare   : constant Boolean := False or else (3 > 5);
begin
   -- Boolean is distinct from Integer; "if 1 then" fails at compile time.
   pragma Assert (Can_Start);
   pragma Assert (not Blocked);
   pragma Assert (not Compare);
end Boolean_Values;
