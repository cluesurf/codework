# Reachable chain survives Go's tracing GC while unreachable closure cycles are reclaimed
var tail = [&name=tail &next=$nil]
var middle = [&name=middle &next=$tail]
var head = [&name=head &next=$middle]

if $true {
    var orphan-a orphan-b = $nil $nil
    set orphan-a = { put $orphan-b }
    set orphan-b = { put $orphan-a }
}

put $head[name] $head[next][name] $head[next][next][name]
