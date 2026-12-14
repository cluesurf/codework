access(all) fun main(): [Bool] {
    // Built-in dictionaries and arrays compare nested contents structurally by value.
    let firstNode: {String: [Int]} = {"a": [1, 2]}
    let secondNode: {String: [Int]} = {"a": [1, 2]}
    let alteredNode: {String: [Int]} = {"a": [1, 3]}

    let sameValue = firstNode == secondNode
    let differentValue = firstNode == alteredNode
    return [sameValue, differentValue]
}
