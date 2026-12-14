namespace NamedArgsDemo;

method Connect(host: String; port: Integer; tls: Boolean): String;
begin
  var scheme := if tls then 'https' else 'http';
  exit $"{scheme}://{host}:{port}";
end;

method Run: String;
begin
  exit Connect(tls := true, port := 443, host := 'example.com');
end;

end.
