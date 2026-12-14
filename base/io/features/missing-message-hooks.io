DynamicProxy := Object clone do(
    forward := method(
        methodName := call message name
        joinedArguments := call evalArgs map(asString) join(", ")
        "called:" .. methodName .. "(" .. joinedArguments .. ")"
    )
)

proxy := DynamicProxy clone
proxy fetchUser(42) println // called:fetchUser(42)
proxy ping() println        // called:ping()
