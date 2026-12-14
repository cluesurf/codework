$version: "2.0"

namespace example.app

// Qualified shape IDs disambiguate Format across csv and tsv namespaces
service ExportService {
    version: "2026-01-01"
    operations: [
        example.csv#Format
        example.tsv#Format
    ]
}
