# Execute directly from source without any build step: pwsh -NoProfile -File hello.ps1
function Write-Hello {
    Write-Output 'Hello, Ada!'
}

Write-Hello
