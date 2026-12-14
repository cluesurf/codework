function Get-FirstEven {
    param([int[]]$Numbers)

    foreach ($number in $Numbers) {
        if (($number % 2) -eq 0) {
            return $number
        }
    }
    return -1
}

Get-FirstEven @(1, 3, 8, 10)
Get-FirstEven @(1, 3, 5)
