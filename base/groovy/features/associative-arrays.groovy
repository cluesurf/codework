def scores = [ada: 95, lin: 88, sam: 91]
scores['lin'] = 92

assert scores['lin'] == 92
assert scores['ada'] == 95
println scores
