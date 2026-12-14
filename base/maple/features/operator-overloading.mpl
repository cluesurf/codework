# Object modules overload built-in operators via exported static operator procedures.
module Vec2()
    option object;
    export x := 0, y := 0;

    export ModuleCopy::static := proc(self::Vec2, proto::Vec2, px::numeric, py::numeric)
        self:-x := px;
        self:-y := py;
    end proc;

    export `+`::static := proc(left::Vec2, right::Vec2)
        return Object(Vec2, left:-x + right:-x, left:-y + right:-y);
    end proc;
end module:

first := Object(Vec2, 1, 2):
second := Object(Vec2, 3, 4):
combined := first + second:
print([combined:-x, combined:-y]); # [4, 6]
