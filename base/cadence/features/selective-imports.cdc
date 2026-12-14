import min, max from "Stats"

access(all) fun main(): [Int] {
    let low = min(3, 7)
    let high = max(3, 7)
    // Calling `abs(-3)` fails at compile time because only `min` and `max` were imported.
    return [low, high]
}
