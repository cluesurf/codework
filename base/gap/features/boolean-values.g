isReady := true;
hasError := false;

Print(isReady and not hasError, "\n");
Print(not isReady or hasError, "\n");
# GAP requires strict booleans in conditions; integers are not booleans
Print(IsBool(1), "\n");
