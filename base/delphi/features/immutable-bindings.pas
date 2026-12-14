program ImmutableBindings;

{$APPTYPE CONSOLE}

begin
  const Port = 8080;
  const NextPort = Port + 1;
  // Port := 9090; // Compile error: Left side cannot be assigned to
  WriteLn(NextPort);
end.
