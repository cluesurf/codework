// Compiled to readable C++ or Go source via `claire -cm greet_mod`
[greet(name:string) : string ->
  "Hello, " /+ name /+ "!"]

[main() : void ->
  printf("~A\n", greet("Ada"))]
