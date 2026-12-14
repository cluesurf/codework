proc circleArea {radius} {
    return [expr {3.141592653589793 * $radius * $radius}]
}

set posInf [expr {double("Inf")}]
set nanRaised [catch {expr {0.0 / 0.0}} nanErr]
puts [circleArea 2.5]
puts "inf=$posInf nanRaised=$nanRaised err=$nanErr"
