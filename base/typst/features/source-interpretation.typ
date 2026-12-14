// Evaluate directly with one command and inspect structured output:
// typst query source-interpretation.typ "<greeting>" --field value --one
#let greeting = "Hello, Ada!"

#metadata(greeting) <greeting>
#greeting
