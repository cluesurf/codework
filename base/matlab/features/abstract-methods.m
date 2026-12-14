% Shape.m
classdef (Abstract) Shape
    methods (Abstract)
        a = area(obj)
    end

    methods
        function text = summary(obj)
            text = sprintf("area=%.1f", obj.area());
        end
    end
end

% Rectangle.m (concrete subclass implementing area)
classdef Rectangle < Shape
    properties
        width (1,1) double
        height (1,1) double
    end

    methods
        function obj = Rectangle(width, height)
            obj.width = width;
            obj.height = height;
        end

        function a = area(obj)
            a = obj.width * obj.height;
        end
    end
end
