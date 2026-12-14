// Booleans are distinct values supporting !, &&, and || with zero implicit integer coercion.
isReady:  true
hasError: false

readyAndClean: isReady && !hasError // true
blocked:       !isReady || hasError // false
compareOr:     false || (3 > 5)     // false
strictBool:    bool & true          // true (bool & 1 fails as bottom _|_)
