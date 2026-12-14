proc pickLabel {flag} {
    if {$flag} {
        set label "enabled"
    } else {
        set label "disabled"
    }
    return $label
}

puts [pickLabel 1]
puts [pickLabel 0]
