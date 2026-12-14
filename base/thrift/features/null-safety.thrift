// Explicit optional field models absent values with fallback handling
struct CityLookupResult {
  1: optional string city,
  2: required string fallback = "unknown",
}

service DirectoryService {
  CityLookupResult findCity(1: required string code),
}
