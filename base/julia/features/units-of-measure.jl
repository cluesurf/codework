using Unitful

distance = 100.0u"m"
elapsed = 10.0u"s"
speed = distance / elapsed

println("speed -> ", speed)

try
    5.0u"m" + 2.0u"s"
catch error
    println("dimension mismatch -> ", typeof(error))
end
