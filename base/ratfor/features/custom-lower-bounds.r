integer function sumEnds()
integer temps(-2:2)
data temps /-10, -5, 0, 5, 10/
return(temps(-2) + temps(2))
end
