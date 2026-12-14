access(all) fun summarize(): Int {
    let count = 42
    let scores = [1.5, 2.5]
    return count + scores.length
}

access(all) fun main(): Int {
    return summarize()
}
