function Get-LargeFileNames {
    param([PSCustomObject[]]$Rows)

    return @(
        $Rows |
            Where-Object { $_.Size -gt 200 } |
            Select-Object -ExpandProperty Name
    )
}

$rows = @(
    [PSCustomObject]@{ Name = 'a.txt'; Size = 120 }
    [PSCustomObject]@{ Name = 'b.txt'; Size = 500 }
)

Get-LargeFileNames $rows
