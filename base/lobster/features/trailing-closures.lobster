// Trailing block syntax binds a closure outside the call parentheses
def repeat_times(count: int, action):
    for(count) i:
        action(i)

let steps: [int] = []
repeat_times(3) i:
    steps.push(i)

print(steps)  // [0, 1, 2]
