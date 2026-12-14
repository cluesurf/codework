// Start the official Dart LSP server with: dart language-server --protocol=lsp
// Hovering over greet reports: String greet(String name)
String greet(String name) => 'Hello, $name!';

void main() {
  print(greet('Ada'));
}
