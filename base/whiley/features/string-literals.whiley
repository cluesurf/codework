type string is int[]

function makeGreeting() -> (string r):
    string greeting = "Hello, \"world\"\n"
    return greeting

public export method test():
    string g = makeGreeting()
    assume |g| == 15
    assume g[0] == 'H'
    assume g[7] == '\"'
    assume g[|g| - 1] == '\n'
