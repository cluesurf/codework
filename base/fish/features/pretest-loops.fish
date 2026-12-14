function halvings --argument-names n
    set -l steps 0
    while test $n -gt 1
        set n (math --scale=0 "$n / 2")
        set steps (math "$steps + 1")
    end
    echo $steps
end

halvings 1
halvings 16
