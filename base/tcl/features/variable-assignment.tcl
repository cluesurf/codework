proc finalScore {} {
    set score 10
    set score [expr {$score + 15}]
    set score 40
    return $score
}

puts [finalScore]
