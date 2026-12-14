spec "lsp-demo" {
  version "0.1.0"
}

type greeting_name "Target name parameter" {
  status verified
}

behavior greet "Return greeting for name with hover docs and go-to-definition" {
  status   verified
  contract "greet(name: greeting_name) -> string"
  types    [greeting_name]

  verify unit "specforge lsp resolves hover signature and definition span"
}
