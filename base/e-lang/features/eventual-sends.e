def counter {
    to double(n :int) :int { return n * 2 }
}

def promised := counter <- double(21)
when (promised) -> {
    println(promised)
} catch problem {
    println(`failed: $problem`)
}
