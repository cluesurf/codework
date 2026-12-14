// Compile-time interface constants exposed on both interface and prototype
[Exposed=(Window, Worker)]
interface RetryPolicy {
  const unsigned long MAX_RETRIES = 3;
  unsigned long totalAttempts(unsigned long extra);
};
