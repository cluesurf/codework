function Find-InGrid {
    param([object[]]$Grid, [int]$Target)

    $foundRow = -1
    $foundColumn = -1

    :outer for ($row = 0; $row -lt $Grid.Length; $row++) {
        for ($column = 0; $column -lt $Grid[$row].Length; $column++) {
            if ($Grid[$row][$column] -eq $Target) {
                $foundRow = $row
                $foundColumn = $column
                break outer
            }
        }
    }

    return @($foundRow, $foundColumn)
}

(Find-InGrid @(@(1, 2, 3), @(4, 5, 6)) 5) -join ', '
(Find-InGrid @(@(1, 2), @(3, 4)) 9) -join ', '
