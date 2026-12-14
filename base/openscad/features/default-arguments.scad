// Optional parameter with a default value of "!"
function greet(name, punctuation = "!") =
  str("Hello, ", name, punctuation);

echo(greet("Ada"));      // ECHO: "Hello, Ada!"
echo(greet("Ada", "?")); // ECHO: "Hello, Ada?"
