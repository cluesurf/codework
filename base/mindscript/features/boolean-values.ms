let isReady: Bool = true
let hasError: Bool = false

let canRun = isReady and not hasError
let blocked = not isReady or hasError
let intAccepted = isType(1, type Bool)

print([canRun, blocked, intAccepted])
