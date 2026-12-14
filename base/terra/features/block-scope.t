terra blockScopeDemo() : {int, int}
    var total : int = 10
    var innerTotal : int = 0
    do
        var total : int = 25
        innerTotal = total
    end
    return innerTotal, total
end

local res = blockScopeDemo()
print(res._0, res._1)
