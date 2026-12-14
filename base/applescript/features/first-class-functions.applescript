script addOne
    on apply(n)
        return n + 1
    end apply
end script

script square
    on apply(n)
        return n * n
    end apply
end script

set operations to {addOne, square}
set current to 3
repeat with op in operations
    set current to op's apply(current)
end repeat
return current
