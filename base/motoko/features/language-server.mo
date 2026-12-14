// Run the Motoko Language Server (`mo-ide` / `vscode-motoko`) in any LSP editor:
// hovering on `greet` reports `(name : Text) -> Text` and go-to-definition
// jumps directly to its declaration below.
module {
  public func greet(name : Text) : Text {
    "Hello, " # name # "!"
  };

  public func verify() : Bool {
    greet("Ada") == "Hello, Ada!"
  };
};
