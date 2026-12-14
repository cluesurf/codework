// Loaded in-process via libyara C API with external integer variable result
rule EmbeddedEvalCheck
{
    meta:
        host_api = "libyara"
    condition:
        (6 * 7 == 42)
}
