version 1.1

workflow build_report_dag {
  input { File raw_csv }
  call make_summary { input: csv = raw_csv }
  call make_report { input: summary = make_summary.summary_json }
  output { File report_html = make_report.report_html }
}

task make_summary {
  input { File csv }
  command <<< cp "~{csv}" summary.json >>>
  output { File summary_json = "summary.json" }
}

task make_report {
  input { File summary }
  command <<< cp "~{summary}" report.html >>>
  output { File report_html = "report.html" }
}
