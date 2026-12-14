// openscad-lsp provides hover signatures and go-to-definition for greet
// Hovering over greet reports: function greet(name)
function greet(name) =
  str("Hello, ", name, "!");

message = greet("Ada");
echo(message);
