function Get-ServicePort {
    param([string]$ServiceName)

    $ports = @{ http = 80; https = 443; ssh = 22 }
    return $ports[$ServiceName]
}

Get-ServicePort 'https'
Get-ServicePort 'ssh'
