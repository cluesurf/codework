terra demoTuple() : {rawstring, int}
    var pair : {rawstring, int} = { "Ada", 1843 }
    return pair._0, pair._1
end

local res = demoTuple()
print(res._0, res._1)
