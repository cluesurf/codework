namespace BoundedGenericsDemo;

method Largest<T>(first, second: T): T; where T is IComparable<T>;
begin
  exit if first.CompareTo(second) >= 0 then first else second;
end;

method Run: tuple of (Integer, String);
begin
  exit (Largest(7, 12), Largest('apple', 'pear'));
end;

end.
