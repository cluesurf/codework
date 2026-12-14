function Add-SignRecord {
    param(
        [int]$Number,
        [System.Collections.Generic.List[string]]$Log
    )

    if ($Number -gt 0) {
        $Log.Add('pos')
    }
    elseif ($Number -eq 0) {
        $Log.Add('zero')
    }
    else {
        $Log.Add('neg')
    }
}

$log = [System.Collections.Generic.List[string]]::new()
Add-SignRecord 4 $log
Add-SignRecord 0 $log
Add-SignRecord (-9) $log
$log -join ', '
