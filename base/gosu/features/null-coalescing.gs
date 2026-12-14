function resolveTimeout(timeout : Integer) : int {
  return timeout ?: 30
}

print(resolveTimeout(null))
print(resolveTimeout(0))
print(resolveTimeout(10))
