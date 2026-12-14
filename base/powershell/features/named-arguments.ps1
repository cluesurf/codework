function Connect-Endpoint {
    param(
        [string]$HostName,
        [int]$Port,
        [bool]$Tls
    )

    $scheme = if ($Tls) { 'https' } else { 'http' }
    return "${scheme}://${HostName}:${Port}"
}

Connect-Endpoint -Tls $true -Port 443 -HostName 'example.com'
