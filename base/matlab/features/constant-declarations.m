classdef RetryPolicy
    properties (Constant)
        MAX_RETRIES = 3
    end

    methods (Static)
        function attempts = totalAttempts(extra)
            attempts = RetryPolicy.MAX_RETRIES + extra;
        end
    end
end
