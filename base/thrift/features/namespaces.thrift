// Namespaces qualify generated symbols cleanly per target language
namespace go format.csv
namespace java com.example.format.csv
namespace py format.csv

service CsvFormatter {
  string format(1: required list<string> cells),
}
