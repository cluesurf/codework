version 1.1

workflow string_literal_demo {
  String greeting = "Hello, \"world\"\n"

  output {
    String text = greeting
    Int char_count = length(sub(greeting, "\n", "")) + 1
  }
}
