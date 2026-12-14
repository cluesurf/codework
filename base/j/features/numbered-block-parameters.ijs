NB. Direct definitions bind positional parameters x (left) and y (right) implicitly.
shifted =: {{ y + 5 }} 10 20 30
product =: {{ x * y }} / 2 3 4

pairs =: ('b' ; 2) , ('a' ; 1) ,: ('c' ; 3)
sorted =: {{ y /: {."1 y }} pairs

ok =: (shifted -: 15 25 35) *. (product = 24) *. (({."1 sorted) -: 'a' ; 'b' ; 'c')
