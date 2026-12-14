define(MAX_VALUE, max(($1), ($2)))

program macroDemo
integer first, second
first = MAX_VALUE(10, 25)
second = MAX_VALUE(3 + 4, 6)
write(*, *) first, second
end
