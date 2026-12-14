spec "string-literals" {
  version "0.1.0"
}

behavior format_greeting "Bind greeting with escaped quotes and newline" {
  status   verified
  contract "greeting == \"Hello, \\\"world\\\"\\n\""

  verify unit "contains escaped quote characters and trailing line feed"
}
