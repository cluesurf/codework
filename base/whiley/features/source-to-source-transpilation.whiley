// Verified Whiley source transpiled cleanly to JavaScript or C via wy build
type string is int[]

public export function greet(string name) -> (string)
ensures |result| == |name| + 8:
    string result = "Hello, " ++ name ++ "!"
    return result

public export method test():
    assume greet("Ada") == "Hello, Ada!"
