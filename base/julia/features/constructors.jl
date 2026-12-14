struct Rectangle
    width::Int
    height::Int
    area::Int

    function Rectangle(width::Int, height::Int)
        if width <= 0 || height <= 0
            throw(ArgumentError("width and height must be positive"))
        end
        return new(width, height, width * height)
    end
end

rectangle = Rectangle(3, 6)
println("width=$(rectangle.width), height=$(rectangle.height), area=$(rectangle.area)")

try
    Rectangle(-1, 4)
catch error
    println("invalid rejected -> ", typeof(error))
end
