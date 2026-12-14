proc parsePositive {text} {
    if {![string is integer -strict $text] || $text <= 0} {
        error "non-positive input: $text"
    }
    return $text
}

proc safeParse {text} {
    try {
        return [parsePositive $text]
    } on error {msg} {
        return 0
    }
}

puts [safeParse "-4"]
puts [safeParse "12"]
