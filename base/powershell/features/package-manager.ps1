# Module manifest (hello-demo.psd1) managed by PowerShellGet / PSResourceGet:
# New-ModuleManifest -Path ./hello-demo.psd1 -ModuleVersion '0.1.0' -FunctionsToExport @('Get-Greeting')
# Validate and publish: Test-ModuleManifest ./hello-demo.psd1; Publish-PSResource -Path ./hello-demo

$manifest = @{
    Name              = 'hello-demo'
    ModuleVersion     = '0.1.0'
    FunctionsToExport = @('Get-Greeting')
}

function Get-Greeting {
    return "$($manifest.Name) ready"
}

Get-Greeting
