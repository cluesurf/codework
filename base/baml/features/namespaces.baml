// BAML maps directory paths to namespaces (`csv/format.baml` -> `csv.format`,
// `tsv/format.baml` -> `tsv.format`), keeping identically named symbols distinct.
function formatCsv(fields: string[]) -> string {
  fields.join(",")
}

function formatTsv(fields: string[]) -> string {
  fields.join("\t")
}

function main() -> void {
  let row = ["a", "b"];
  log.info(formatCsv(row));
  log.info(formatTsv(row));
}
