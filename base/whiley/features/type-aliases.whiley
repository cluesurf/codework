type Point2D is {int x, int y}

function manhattan(Point2D p) -> (int r)
requires p.x >= 0 && p.y >= 0
ensures r == p.x + p.y:
    return p.x + p.y

public export method test():
    {int x, int y} raw = {x: 3, y: 4}
    assume manhattan(raw) == 7
