// Deterministic build: bicep build hello.bicep yields identical ARM JSON SHA-256 across paths
output greeting string = 'Hello, Ada!'
