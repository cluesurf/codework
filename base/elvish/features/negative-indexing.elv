fn tail-pair {|items|
    put [$items[-1] $items[-2]]
}

put (tail-pair [10 20 30 40 50])
