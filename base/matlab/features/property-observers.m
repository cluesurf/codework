classdef Thermostat < handle
    properties (SetObservable)
        targetTemp (1,1) double = 20
    end

    properties
        log (1,:) string = string.empty
        previousTemp (1,1) double = 20
    end

    methods
        function obj = Thermostat()
            addlistener(obj, "targetTemp", "PreSet", @(~, ~) obj.captureOld());
            addlistener(obj, "targetTemp", "PostSet", @(~, ~) obj.recordChange());
        end
    end

    methods (Access = private)
        function captureOld(obj)
            obj.previousTemp = obj.targetTemp;
        end

        function recordChange(obj)
            entry = sprintf("%g->%g", obj.previousTemp, obj.targetTemp);
            obj.log(end + 1) = entry;
        end
    end
end
