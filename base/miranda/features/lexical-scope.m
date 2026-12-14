|| Free variables resolve in their defining scope rather than the caller's scope
base :: num
base = 10

add_base :: num -> num
add_base x = x + base

caller :: num
caller = add_base 5
  where
    base = 100
