String greet(String name, String punctuation = '!') {
    return "Hello, ${name}${punctuation}"
}

assert greet('Ada') == 'Hello, Ada!'
assert greet('Ada', '?') == 'Hello, Ada?'
println([greet('Ada'), greet('Ada', '?')])
