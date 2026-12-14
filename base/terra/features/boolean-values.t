terra checkFlags() : {bool, bool}
    var isReady : bool = true
    var hasError : bool = false
    return isReady and not hasError, not isReady or hasError
end

local res = checkFlags()
print(res._0, res._1)
