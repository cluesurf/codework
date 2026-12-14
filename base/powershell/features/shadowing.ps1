$value = '42'

$finalValue = & {
    $value = [int]::Parse($value)
    & {
        $value = $value * 2
        return $value
    }
}

$finalValue
$value
