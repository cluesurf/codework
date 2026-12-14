rule ClassifyScoreBand
{
    strings:
        $perfect = "100" fullword
        $strong  = /(8[0-9]|9[0-9])/ fullword
        $passing = /(6[0-9]|7[0-9])/ fullword
    condition:
        $perfect or $strong or $passing or (filesize > 0)
}
