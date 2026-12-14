function Invoke-WithCleanup {
    param(
        [bool]$ShouldFail,
        [System.Collections.Generic.List[string]]$Log
    )

    try {
        $Log.Add('open')
        if ($ShouldFail) {
            throw 'Simulated failure'
        }
    }
    finally {
        $Log.Add('closed')
    }
}

$okLog = [System.Collections.Generic.List[string]]::new()
Invoke-WithCleanup -ShouldFail $false -Log $okLog
$okLog -join ', '

$failLog = [System.Collections.Generic.List[string]]::new()
try { Invoke-WithCleanup -ShouldFail $true -Log $failLog } catch {}
$failLog -join ', '
