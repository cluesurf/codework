TEMPLATE = aux

summary_json.target = summary.json
summary_json.depends = raw.csv
summary_json.commands = python3 scripts/summarize.py raw.csv > summary.json

report_html.target = report.html
report_html.depends = summary.json
report_html.commands = python3 scripts/render_report.py summary.json > report.html

QMAKE_EXTRA_TARGETS += summary_json report_html
PRE_TARGETDEPS += report.html
