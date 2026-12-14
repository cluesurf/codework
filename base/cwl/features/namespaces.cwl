cwlVersion: v1.2
class: CommandLineTool
$namespaces:
  csv: "https://example.org/formats/csv#"
  tsv: "https://example.org/formats/tsv#"
baseCommand: [cat]
inputs:
  csv_input:
    type: File
    format: csv:format
  tsv_input:
    type: File
    format: tsv:format
outputs:
  merged:
    type: stdout
