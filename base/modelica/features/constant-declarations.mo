package RetryConfig
  constant Integer MAX_RETRIES = 3;

  function totalAttempts
    input Integer extra;
    output Integer total;
  algorithm
    total := MAX_RETRIES + extra;
  end totalAttempts;

  // totalAttempts(2) evaluates to 5
  constant Integer sample = totalAttempts(2);
end RetryConfig;
