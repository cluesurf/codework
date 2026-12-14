def colors = [
    'red',
    'green',
    'blue',
]

def palette = [
    first: colors[0],
    second: colors[2],
]

String joinTwo(String first, String second) {
    return "${first}-${second}"
}

assert colors.size() == 3
assert joinTwo(palette.first, palette.second) == 'red-blue'
println([colors.size(), joinTwo(palette.first, palette.second)])
