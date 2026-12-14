% String interpolation embeds expressions directly with \(expr).
function string: format_status(string: name, int: unread_count) =
  "Hello, \(name) (\(unread_count) unread)";

string: banner = format_status("Ada", 3);
constraint assert(banner == "Hello, Ada (3 unread)", "unexpected formatted string");

solve satisfy;
output [
  banner, "\n"
];
