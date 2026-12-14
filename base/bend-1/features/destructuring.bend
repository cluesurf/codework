object Point { x, y }

def unpack():
  point = Point { x: 3, y: 4 }
  open Point: point
  (name, score) = ("Ada", 42)
  return (point.x, point.y, name, score)

def main:
  return unpack()
