namespace NullCoalescingDemo;

method ResolveTimeout(timeout: nullable Integer): Integer;
begin
  exit timeout ?? 30;
end;

method Run: tuple of (Integer, Integer);
begin
  exit (ResolveTimeout(nil), ResolveTimeout(0));
end;

end.
