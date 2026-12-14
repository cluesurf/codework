func resolveTimeout(_ configured: Int?) -> Int {
    configured ?? 30
}

print(resolveTimeout(nil))
print(resolveTimeout(0))
print(resolveTimeout(10))
