func findCity(code string) string? => code == 'BKY' ? 'Berkeley' : null

output knownCity string = findCity('BKY') ?? 'unknown'
output missingCity string = findCity('ZZZ') ?? 'unknown'
