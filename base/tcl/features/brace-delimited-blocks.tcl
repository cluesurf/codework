proc clamp {value low high} {
    if {$value < $low} {
        return $low
    } elseif {$value > $high} {
        return $high
    } else {
        return $value
    }
}

puts [clamp -3 0 10]
puts [clamp 7 0 10]
puts [clamp 25 0 10]
