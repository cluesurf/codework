open util/integer

abstract sig Shape {}
sig Circle extends Shape { radius: one Int }
sig Rectangle extends Shape { width, height: one Int }

// Alloy uses exact Int arithmetic; area uses integer scaling for circles
fun area[s: Shape]: Int {
  s in Circle implies mul[3, mul[s.radius, s.radius]]
  else mul[s.width, s.height]
}

run { some c: Circle, r: Rectangle | c.radius = 2 and r.width = 3 and r.height = 4 and area[c] = 12 and area[r] = 12 } for 2, 6 Int
