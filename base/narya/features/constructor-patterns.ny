def Shape : Type := data [
| circle. (r : Float)
| rect. (w : Float) (h : Float)
]

def area (shape : Shape) : Float := match shape [
| circle. r => mulFloat 3.14159 (mulFloat r r)
| rect. w h => mulFloat w h
]
