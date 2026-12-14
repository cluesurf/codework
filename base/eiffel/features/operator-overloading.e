expanded class VEC2
create
    default_create, make
feature
    x, y: INTEGER

    make (a_x, a_y: INTEGER)
        do
            x := a_x
            y := a_y
        end

    plus alias "+" (other: VEC2): VEC2
        do
            create Result.make (x + other.x, y + other.y)
        end
end
