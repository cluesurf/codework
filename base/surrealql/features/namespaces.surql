DEFINE FUNCTION fn::csv::format($items: array<string>) -> string {
  RETURN array::join($items, ",");
};

DEFINE FUNCTION fn::tsv::format($items: array<string>) -> string {
  RETURN array::join($items, "\t");
};

RETURN {
  csv: fn::csv::format(["ada", "42"]),
  tsv: fn::tsv::format(["ada", "42"]),
};
