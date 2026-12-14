function first_even
    for n in $argv
        if test (math "$n % 2") -eq 0
            echo $n
            return 0
        end
    end
    echo -1
    return 1
end

first_even 3 7 8 12
