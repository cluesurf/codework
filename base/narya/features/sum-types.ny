def Shape : Type := data [
| circle. (radius : Float)
| rectangle. (width : Float) (height : Float)
]

def area (shape : Shape) : Float := match shape [
| circle. r => mulFloat 3.14159265 (mulFloat r r)
| rectangle. w h => mulFloat w h
]

def a1 : Float := area (circle. 2.0)
def a2 : Float := area (rectangle. 3.0 4.0)
