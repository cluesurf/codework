OPENQASM 3.0;

duration twoMinutes = 120s;
duration thirtySeconds = 30s;
duration timeout = twoMinutes + thirtySeconds;

// Dividing two durations yields a dimensionless floating-point ratio
float[64] totalMilliseconds = timeout / 1ms;
