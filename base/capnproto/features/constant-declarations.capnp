@0x960fa3917485b54d;

const maxRetries :UInt32 = 3;

struct RetryPolicy {
  baseRetries @0 :UInt32 = .maxRetries;
  extraRetries @1 :UInt32 = 2;
}

interface RetryPlanner {
  totalAttempts @0 (extra :UInt32) -> (attempts :UInt32);
}

const defaultPolicy :RetryPolicy = (
  baseRetries = .maxRetries,
  extraRetries = 2
);

const sampleTotalAttempts :UInt32 = 5;
