// Official Hack LSP server: hh_client lsp
// Hovering over greet reports: (function(string $name): string)
// Go-to-definition jumps from the call site below to this declaration.
function greet(string $name): string {
  return "Hello, {$name}!";
}

<<__EntryPoint>>
function main(): void {
  $message = greet('Ada');
  echo $message . "\n";
}
