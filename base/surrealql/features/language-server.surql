-- Typed SurrealQL function inspected via SurrealQL LSP hover and go-to-definition
DEFINE FUNCTION fn::greet($name: string) -> string {
  RETURN string::concat("Hello, ", $name, "!");
};

RETURN fn::greet("Ada");
