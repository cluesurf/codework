% PointStruct.m (value class: copied independently on mutation)
classdef PointStruct
    properties
        x (1,1) double
    end
    methods
        function obj = PointStruct(x)
            obj.x = x;
        end
    end
end

% PointClass.m (handle class: shared reference aliased across variables)
classdef PointClass < handle
    properties
        x (1,1) double
    end
    methods
        function obj = PointClass(x)
            obj.x = x;
        end
    end
end

% copyStruct = originalStruct; copyStruct.x = 99; -> originalStruct.x == 1
% copyClass = originalClass;   copyClass.x = 99;  -> originalClass.x == 99
