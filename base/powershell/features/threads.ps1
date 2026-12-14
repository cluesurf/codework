# Uses the official ThreadJob module shipped with PowerShell 7.
function Get-ThreadedSum {
    param([int[]]$Left, [int[]]$Right)

    $worker = {
        param([int[]]$Numbers)
        $partial = 0
        foreach ($number in $Numbers) {
            $partial += $number
        }
        return $partial
    }

    $slots = [int[]]::new(2)
    $leftJob = Start-ThreadJob -ScriptBlock $worker -ArgumentList (,$Left)
    $rightJob = Start-ThreadJob -ScriptBlock $worker -ArgumentList (,$Right)

    $slots[0] = Receive-Job -Job $leftJob -Wait -AutoRemoveJob
    $slots[1] = Receive-Job -Job $rightJob -Wait -AutoRemoveJob
    return $slots[0] + $slots[1]
}

Get-ThreadedSum -Left @(1, 2, 3) -Right @(4, 5, 6)
