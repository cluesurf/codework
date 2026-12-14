namespace SharedGreeting;

method Greet(name: String): String;
begin
  exit 'Hello, ' + name + '!';
end;

method TargetPlatform: String;
begin
  {$IF ECHOES}
  exit '.NET';
  {$ELSEIF COOPER}
  exit 'JVM';
  {$ELSE}
  exit 'Native';
  {$ENDIF}
end;

end.
