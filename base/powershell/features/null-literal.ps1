function Get-DisplayName {
    param([object]$Nickname)

    if ($null -eq $Nickname) {
        return 'guest'
    }
    return "$Nickname"
}

$nickname = $null
Get-DisplayName $nickname
Get-DisplayName 'Ada'
Get-DisplayName ''
