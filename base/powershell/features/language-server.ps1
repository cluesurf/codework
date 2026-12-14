# Official PowerShell Editor Services (PSES) provides LSP hover and go-to-definition.
# Hover on Format-Greeting reports: [string] Format-Greeting([string]$Name)

function Format-Greeting {
    [OutputType([string])]
    param(
        [Parameter(Mandatory)]
        [string]$Name
    )

    return "Hello, $Name!"
}

Format-Greeting -Name 'Ada'
