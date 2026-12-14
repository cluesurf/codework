capture program drop greet
program define greet, rclass
    syntax anything(name=name) [, Punctuation(string)]
    if "`punctuation'" == "" local punctuation "!"
    return local message "Hello, `name'`punctuation'"
end

greet Ada
display "`r(message)'"
greet Ada, punctuation("?")
display "`r(message)'"
