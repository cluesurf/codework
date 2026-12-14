// Dedicated boolean type for flags and predicates
dictionary ReadinessFlags {
  boolean isReady = true;
  boolean hasError = false;
};

[Exposed=(Window, Worker)]
interface ReadinessCheck {
  boolean canProceed(ReadinessFlags flags);
  boolean isBlocked(ReadinessFlags flags);
};
