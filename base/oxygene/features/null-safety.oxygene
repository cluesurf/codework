namespace NullSafetyDemo;

method FindCity(code: String): nullable String;
begin
  exit if code = 'BKY' then 'Berkeley' else nil;
end;

method ResolveCity(code: String): not nullable String;
begin
  exit FindCity(code) ?? 'unknown';
end;

method Run: tuple of (String, String);
begin
  exit (ResolveCity('BKY'), ResolveCity('ZZZ'));
end;

end.
