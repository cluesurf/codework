function Format-Row {
    param([string]$Label, [double]$Value)

    $row = '{0,-6}={1:F2}' -f $Label, $Value
    return $row
}

Format-Row 'pi' 3.14159
Format-Row 'e' 2.71828
