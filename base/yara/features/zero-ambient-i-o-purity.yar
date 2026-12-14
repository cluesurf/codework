rule PureNameNormalization
{
    strings:
        $ada = /^\s*Ada\s*$/
    condition:
        // YARA exposes no clock, filesystem, or environment I/O inside rules
        $ada
}
