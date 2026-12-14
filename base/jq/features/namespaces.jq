import "csv" as csv;
import "tsv" as tsv;

def main:
  {
    csv: (["Ada", "42"] | csv::format),
    tsv: (["Ada", "42"] | tsv::format)
  };

main
