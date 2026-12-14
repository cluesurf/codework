proc yieldSteps {} {
    yield "first"
    yield "second"
}

proc runTask {} {
    yieldSteps
    return "done"
}

puts [coroutine job runTask]
puts [job]
puts [job]
