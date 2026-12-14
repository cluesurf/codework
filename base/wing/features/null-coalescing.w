let resolveTimeout = (configured: num?): num => {
  return configured ?? 30;
};

assert(resolveTimeout(nil) == 30);
assert(resolveTimeout(0) == 0);
assert(resolveTimeout(15) == 15);
