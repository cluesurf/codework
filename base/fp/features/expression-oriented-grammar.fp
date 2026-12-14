# Conditional combining form evaluates directly to a string atom
Def isEven = eq o [mod o [id, ~2], ~0]
Def label = (isEven -> ~"even" ; ~"odd")

label : 4
label : 7
