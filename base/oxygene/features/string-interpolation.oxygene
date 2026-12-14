namespace InterpolationDemo;

method FormatStatus(name: String; unreadCount: Integer): String;
begin
  exit $"Hello, {name} ({unreadCount} unread)";
end;

method Run: String;
begin
  exit FormatStatus('Ada', 3);
end;

end.
