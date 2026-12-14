function sum_pair --argument-names a b
    set -l left (math "$a + 1")
    set -l right (math "$b + 1")
    math "$left + $right"
end

sum_pair 4 9
