$script:callCounter = 0

function Invoke-BumpSlot {
    param([int[]]$Counts, [scriptblock]$GetIndex)

    $Counts[(& $GetIndex)] += 5
}

$counts = [int[]]@(10, 20)
$getIndex = {
    $script:callCounter++
    return 1
}

Invoke-BumpSlot -Counts $counts -GetIndex $getIndex
$counts -join ', '
$script:callCounter
