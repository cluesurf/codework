# Pyret compiles .arr modules to standalone JavaScript:
# pyret --build-runnable greet.arr && node greet.jarr
fun greet(name :: String) -> String:
  "Hello, " + name + "!"
where:
  greet("Ada") is "Hello, Ada!"
end
