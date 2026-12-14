import java.util.stream.Collectors

String badge = "\u03BB \uD83D\uDE80"
List<Integer> scalars = badge.codePoints().boxed().collect(Collectors.toList())

assert badge == 'λ 🚀'
assert scalars == [0x03BB, 0x0020, 0x1F680]
println badge
println scalars.collect { String.format('0x%04X', it) }
