namespace GenericsDemo;

method FirstOrDefault<T>(items: array of T; fallback: T): T;
begin
  exit if length(items) > 0 then items[0] else fallback;
end;

method Run: tuple of (Integer, String);
begin
  var n := FirstOrDefault<Integer>([10, 20], 0);
  var s := FirstOrDefault<String>(new String[0], 'none');
  exit (n, s);
end;

end.
