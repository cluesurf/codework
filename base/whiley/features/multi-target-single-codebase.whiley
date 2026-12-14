// Shared Whiley module compiled via wy.toml to both JS (wyjs) and JVM (wyjc)
package greeter

type string is int[]

public export function greet(string name) -> (string):
    return "Hello, " ++ name ++ "!"

public export method test():
    assume greet("Ada") == "Hello, Ada!"
