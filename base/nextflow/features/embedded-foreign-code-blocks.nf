nextflow.enable.dsl = 2

process ADD_FAST {
    input:
    tuple val(a), val(b)
    output:
    stdout
    script:
    """
    #!/usr/bin/env python3
    print(${a} + ${b}, end="")
    """
}

workflow {
    Channel.of([19, 23]) | ADD_FAST | view
}
