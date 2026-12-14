# Chained tasks form a DAG ordered by addtask after/before with stamp caching
SUMMARY = "Chained CSV to JSON to HTML report build graph"
LICENSE = "MIT"

SRC_URI = "file://raw.csv"

do_build_summary() {
    mkdir -p "${B}"
    rows="$(wc -l < "${WORKDIR}/raw.csv")"
    printf '{"rows": %s}\n' "${rows}" > "${B}/summary.json"
}

do_build_report() {
    summary="$(cat "${B}/summary.json")"
    printf '<html><body>%s</body></html>\n' "${summary}" > "${B}/report.html"
}

addtask build_summary after do_unpack before do_build_report
addtask build_report after do_build_summary before do_build
