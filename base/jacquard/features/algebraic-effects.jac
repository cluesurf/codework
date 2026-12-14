effect Ask where {
  ask-name : () -> Text
}

greet : () ->{Ask} Text
greet() = "Hello, " ++ ask-name() ++ "!"

result = handle greet() {
  | return msg -> msg
  | ask-name() resume k -> k("Ada")
}
