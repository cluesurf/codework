// Official LSP support ships in Microsoft.PowerFx.LanguageServerProtocol
// Hovering over greet reports signature: greet(name: Text): Text
greet(name: Text): Text =
    $"Hello, {name}!";

// Go-to-definition on greet jumps directly to the declaration above
welcome = greet("Ada"); // "Hello, Ada!"
