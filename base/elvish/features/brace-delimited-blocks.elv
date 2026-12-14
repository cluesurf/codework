fn clamp {|value low high|
    if (< $value $low) {
        put $low
    } elif (> $value $high) {
        put $high
    } else {
        put $value
    }
}

put (clamp -3 0 10) (clamp 15 0 10) (clamp 6 0 10)
