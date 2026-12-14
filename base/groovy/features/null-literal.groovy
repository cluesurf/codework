String nickname = null

String displayName(String candidate) {
    return candidate == null ? 'guest' : candidate
}

assert displayName(nickname) == 'guest'
assert displayName('') == ''
assert displayName('Ada') == 'Ada'
println([displayName(null), displayName('Ada')])
