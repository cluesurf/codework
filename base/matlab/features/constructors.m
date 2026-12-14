classdef Rectangle
    properties (SetAccess = private)
        width (1,1) double
        height (1,1) double
        area (1,1) double
    end

    methods
        function obj = Rectangle(width, height)
            if width <= 0 || height <= 0
                error("Rectangle:InvalidDimensions", "Width and height must be positive.");
            end
            obj.width = width;
            obj.height = height;
            obj.area = width * height;
        end
    end
end
