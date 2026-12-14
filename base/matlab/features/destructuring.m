% Multiple output assignment unpacks fields and cell pairs in one step
point = struct("x", 3, "y", 4);
pair = {"Ada", 42};

[x, y] = deal(point.x, point.y);
[name, score] = pair{:};

assert(x == 3 && y == 4);
assert(name == "Ada" && score == 42);
