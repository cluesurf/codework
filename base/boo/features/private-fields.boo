class SecretCounter:
    private _count as int = 0

    def next() as int:
        _count += 1
        return _count

counter = SecretCounter()
print(counter.next())  # 1
print(counter.next())  # 2
# counter._count  # compile error: private field is inaccessible outside SecretCounter
