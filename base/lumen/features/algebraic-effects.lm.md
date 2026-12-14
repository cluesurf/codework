effect Ask
  cell name() -> String
end

cell greet() -> String / {Ask}
  let target = perform Ask.name()
  return "Hello, {target}!"
end

cell main() -> String
  return handle greet() with
    Ask.name() -> resume("Ada")
  end
end
