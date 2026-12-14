def makePoint(x :int, y :int) {
    return def point {
        to x() :int { return x }
        to y() :int { return y }
    }
}
def pointParts(p, _) { return [p.x(), p.y()] }

def via (pointParts) [x, y] := makePoint(3, 4)
def [name, score] := ["Ada", 42]
println([x, y, name, score])
