rule FirstClassDimensionPattern
{
    strings:
        $digits = /[0-9]+/
        $pair   = /[0-9]+x[0-9]+/
        $label  = "size "
    condition:
        $label and $digits and $pair and (@pair[1] == @label[1] + 5)
}
