class ChainNode {
    [string]$Value
    [ChainNode]$Next

    ChainNode([string]$value) {
        $this.Value = $value
    }
}

function New-OrphanCycle {
    $orphanA = [ChainNode]::new('orphanA')
    $orphanB = [ChainNode]::new('orphanB')
    $orphanA.Next = $orphanB
    $orphanB.Next = $orphanA
    return @([WeakReference]::new($orphanA), [WeakReference]::new($orphanB))
}

$head = [ChainNode]::new('head')
$head.Next = [ChainNode]::new('middle')
$head.Next.Next = [ChainNode]::new('tail')

$weakOrphans = New-OrphanCycle
[GC]::Collect()
[GC]::WaitForPendingFinalizers()
[GC]::Collect()

$head.Next.Next.Value
"$($weakOrphans[0].IsAlive), $($weakOrphans[1].IsAlive)"
