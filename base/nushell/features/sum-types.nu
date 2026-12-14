# Tagged records paired with `oneof` signatures and structural `match`
# model algebraic sum types cleanly in Nushell.
def circle [radius: float]: nothing -> record<kind: string, radius: float> {
  { kind: "circle", radius: $radius }
}

def rectangle [
  width: float
  height: float
]: nothing -> record<kind: string, width: float, height: float> {
  { kind: "rectangle", width: $width, height: $height }
}

def area [
  shape: oneof<record<kind: string, radius: float>, record<kind: string, width: float, height: float>>
]: nothing -> float {
  match $shape {
    { kind: "circle", radius: $r } => (3.14159265 * $r * $r)
    { kind: "rectangle", width: $w, height: $h } => ($w * $h)
    _ => { error make { msg: "unknown shape variant" } }
  }
}

print (area (circle 2.0) | math round --precision 5)
print (area (rectangle 3.0 4.0))
