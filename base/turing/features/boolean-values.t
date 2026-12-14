var isReady : boolean := true
var hasError : boolean := false
var canProceed : boolean := isReady and not hasError
var failed : boolean := not isReady or hasError
% Turing enforces strict boolean typing: integers like 1 cannot be used as booleans
put "canProceed=", canProceed, " failed=", failed
