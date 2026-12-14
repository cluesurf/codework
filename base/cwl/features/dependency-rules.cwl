cwlVersion: v1.2
class: Workflow
inputs:
  raw_csv: File
outputs:
  report_html:
    type: File
    outputSource: build_report/html
steps:
  build_summary:
    run: summarize.cwl
    in: { raw: raw_csv }
    out: [summary_json]
  build_report:
    run: render-report.cwl
    in: { summary: build_summary/summary_json }
    out: [html]
