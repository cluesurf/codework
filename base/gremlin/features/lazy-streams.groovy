import java.util.stream.IntStream

def evens = IntStream.iterate(1, { int n -> n + 1 })
    .filter { int n -> n % 2 == 0 }
    .limit(4)
    .boxed()
    .toList()

assert evens == [2, 4, 6, 8]
