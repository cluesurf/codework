func isWeekend(_ day: String) -> Bool {
    switch day {
    case "Sat", "Sun":
        return true
    default:
        return false
    }
}

print(isWeekend("Sat"))
print(isWeekend("Sun"))
print(isWeekend("Mon"))
