LET $timeout = 2m + 30s;

RETURN {
  timeout: $timeout,
  millis: duration::millis($timeout),
};
