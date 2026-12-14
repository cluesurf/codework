% Printable.m
classdef Printable
    methods
        function text = printLabel(~)
            text = "label";
        end
    end
end

% Serializable.m
classdef Serializable
    methods
        function raw = toBytes(~)
            raw = uint8([1, 2]);
        end
    end
end

% Document.m inherits from both Printable and Serializable
classdef Document < Printable & Serializable
end
