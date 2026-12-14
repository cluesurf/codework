nextflow.enable.dsl = 2

process BUILD_SUMMARY {
    input: path rawCsv
    output: path "summary.json"
    script:
    """
    awk -F, 'END { printf "{\\"rows\\": %d}\\n", NR - 1 }' ${rawCsv} > summary.json
    """
}

process BUILD_REPORT {
    input: path summaryJson
    output: path "report.html"
    script:
    """
    printf '<html><body>%s</body></html>\n' "\$(cat ${summaryJson})" > report.html
    """
}

workflow {
    Channel.fromPath("raw.csv") | BUILD_SUMMARY | BUILD_REPORT | view
}
