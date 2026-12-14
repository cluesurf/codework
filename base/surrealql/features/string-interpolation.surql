DEFINE FUNCTION fn::format_status($name: string, $unread_count: int) -> string {
  RETURN string::concat("Hello, ", $name, " (", $unread_count, " unread)");
};

RETURN fn::format_status("Ada", 3);
