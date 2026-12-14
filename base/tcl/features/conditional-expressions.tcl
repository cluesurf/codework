set temp 22
set tier [expr {$temp >= 30 ? "hot" : ($temp >= 15 ? "mild" : "cold")}]
puts $tier
