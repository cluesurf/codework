procedure Immutable_Bindings with SPARK_Mode => On is
   Port      : constant Natural := 8080;
   Next_Port : constant Natural := Port + 1;
begin
   -- Reassigning a constant is rejected at compile time:
   -- Port := 9090;
   pragma Assert (Next_Port = 8081);
end Immutable_Bindings;
