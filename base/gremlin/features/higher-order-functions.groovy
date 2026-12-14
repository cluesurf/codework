def applyTwice(Closure<Integer> fn, int value) {
    fn(fn(value))
}

int result = applyTwice({ int x -> x + 3 }, 4)
assert result == 10
