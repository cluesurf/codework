enum USER_NAME = 1

type user_record(object value)
    return sequence(value) and length(value) >= 1 and sequence(value[USER_NAME])
end type

function greet_maybe(object x)
    if user_record(x) then
        return "Hello, " & x[USER_NAME]
    end if
    return "Guest"
end function

puts(1, greet_maybe({"Ada"}) & "\n")
puts(1, greet_maybe(42) & "\n")
