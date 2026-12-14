# Multiple assignment unpacks operands from structured values and pairs in one step.
point := Point(3, 4):
pair := ["Ada", 42]:

x, y := op(point):
name, score := op(pair):

print([x, y]);       # [3, 4]
print([name, score]); # ["Ada", 42]
