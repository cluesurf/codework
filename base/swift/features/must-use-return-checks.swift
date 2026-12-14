enum SaveError: Error {
    case failed
}

func saveRecord(_ id: Int) -> Result<Bool, SaveError> {
    id > 0 ? .success(true) : .failure(.failed)
}

// A bare call `saveRecord(1)` emits a compile-time unused-result warning.
let status = saveRecord(1)
print(status)
