classdef SecretCounter < handle
    properties (Access = private)
        count (1,1) double = 0
    end

    methods
        function value = next(obj)
            obj.count = obj.count + 1;
            value = obj.count;
        end
    end
end
