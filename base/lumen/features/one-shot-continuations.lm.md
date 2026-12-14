effect AskName
  cell request() -> String
end

cell greetUser() -> String / {AskName}
  let name = perform AskName.request()
  return "Hello, {name}!"
end

cell main() -> String
  return handle greetUser() with
    AskName.request() ->
      # One-shot continuation: a second resume(...) raises an error
      resume("Ada")
  end
end
