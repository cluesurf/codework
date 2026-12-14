function sum_all
    set -l total 0
    for value in $argv
        set total (math "$total + $value")
    end
    echo $total
end

sum_all 1 2 3 4
