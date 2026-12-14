MACHINE StatsClient
INCLUDES Stats
PROMOTES min, max
OPERATIONS
  lo <-- smallest =
  BEGIN
    // Only min and max are promoted; abs remains unexposed
    lo <-- min(3, 7)
  END
END
