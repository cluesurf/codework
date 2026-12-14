nextflow.enable.dsl = 2

process TRIM_TEXT {
    input: val text
    output: val trimmed
    exec: trimmed = text.trim()
}

process TITLE_WORDS {
    input: val text
    output: val titled
    exec: titled = text.split(/\s+/).collect { it.capitalize() }.join(' ')
}

workflow {
    Channel.of(' ada lovelace ') | TRIM_TEXT | TITLE_WORDS | view
}
