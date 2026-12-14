# Interactive REPL session: pwsh -NoLogo
# PS > $x = 21
# PS > $x * 2
# 42

$runspace = [runspacefactory]::CreateRunspace()
$shell = [powershell]::Create()
try {
    $runspace.Open()
    $shell.Runspace = $runspace
    $null = $shell.AddScript('$x = 21').Invoke()
    $shell.Commands.Clear()
    $result = $shell.AddScript('$x * 2').Invoke()
    [int]$result[0]
}
finally {
    $shell.Dispose()
    $runspace.Dispose()
}
