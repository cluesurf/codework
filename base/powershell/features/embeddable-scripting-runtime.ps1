# Host C# / .NET embedding via Microsoft.PowerShell.SDK:
# using var runtime = System.Management.Automation.PowerShell.Create();
# var result = runtime.AddScript("return 6 * 7").Invoke()[0]; // 42

function Invoke-HostedScript {
    param([string]$Source)

    $runtime = [powershell]::Create()
    try {
        $null = $runtime.AddScript($Source)
        $output = $runtime.Invoke()
        return [int]$output[0]
    }
    finally {
        $runtime.Dispose()
    }
}

Invoke-HostedScript 'return 6 * 7'
