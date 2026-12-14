# Greeting Module

Lumen extracts executable code fences from Markdown prose while ignoring
surrounding documentation.

```lumen
cell greet(name: String) -> String
  return "Hello, {name}!"
end

cell main() -> String
  return greet("Ada")
end
```
