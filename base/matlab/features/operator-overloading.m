classdef Vec2
    properties
        x (1,1) double
        y (1,1) double
    end

    methods
        function obj = Vec2(x, y)
            obj.x = x;
            obj.y = y;
        end

        function result = plus(left, right)
            result = Vec2(left.x + right.x, left.y + right.y);
        end
    end
end
