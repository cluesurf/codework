fn first-even {|nums|
    for n $nums {
        if (== (% $n 2) 0) {
            put $n
            return
        }
    }
    put -1
}

put (first-even [3 7 8 10]) (first-even [1 3 5])
