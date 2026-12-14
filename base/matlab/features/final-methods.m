% TokenIssuer.m (Sealed prevents subclasses from overriding algorithm)
classdef TokenIssuer
    methods (Sealed)
        function name = algorithm(~)
            name = "SHA-256";
        end
    end

    methods
        function text = label(~)
            text = "default";
        end
    end
end

% CustomIssuer.m (overrides label; overriding algorithm raises a class error)
classdef CustomIssuer < TokenIssuer
    methods
        function text = label(~)
            text = "custom";
        end
    end
end
