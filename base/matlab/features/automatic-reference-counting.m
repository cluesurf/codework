% Handle objects use reference counting and run delete() when the last handle drops
classdef TrackedBuffer < handle
    properties
        label (1,1) string
        logHandle
    end

    methods
        function obj = TrackedBuffer(label, logHandle)
            obj.label = label;
            obj.logHandle = logHandle;
        end

        function delete(obj)
            obj.logHandle.entries(end + 1) = "deinit:" + obj.label;
        end
    end
end

% Clearing 'first' leaves 'second' holding the reference (log stays empty).
% Clearing 'second' drops the reference count to zero and runs delete() immediately:
% first = TrackedBuffer("alpha", log); second = first;
% clear first;  % log.entries == []
% clear second; % log.entries == ["deinit:alpha"]
