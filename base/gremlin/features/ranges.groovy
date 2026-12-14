int total = 0
(2..10).step(2).each { int n ->
    total += n
}

assert total == 30
