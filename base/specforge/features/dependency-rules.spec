spec "build-pipeline" {
  version "0.1.0"
}

type artifact "Tracked build file node" {
  status verified
}

behavior raw_csv "Source raw.csv input data" {
  status verified
  types  [artifact]
}

behavior summary_json "Derive summary.json from raw.csv" {
  status  verified
  depends [raw_csv]
  types   [artifact]
}

behavior report_html "Render report.html from summary.json" {
  status  verified
  depends [summary_json]
  types   [artifact]
}
