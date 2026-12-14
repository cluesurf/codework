String nickname = null

def displayName(String value) {
    value == null ? 'guest' : value
}

assert displayName(nickname) == 'guest'
assert displayName('') == ''
assert displayName('Ada') == 'Ada'
