resource "terraform_data" "raw_csv" {
  input = "raw.csv"
}

resource "terraform_data" "summary_json" {
  input      = "summary.json <- ${terraform_data.raw_csv.output}"
  depends_on = [terraform_data.raw_csv]
}

resource "terraform_data" "report_html" {
  input      = "report.html <- ${terraform_data.summary_json.output}"
  depends_on = [terraform_data.summary_json]
}
