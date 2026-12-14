model BooleanDemo
  constant Boolean isReady = true;
  constant Boolean hasError = false;
  constant Boolean canProceed = isReady and not hasError; // true
  constant Boolean failed = (not isReady) or hasError;    // false
  // Integers such as 1 are strictly rejected where Boolean is expected
end BooleanDemo;
