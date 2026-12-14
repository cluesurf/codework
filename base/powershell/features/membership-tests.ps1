function Test-AllowedRole {
    param([string]$Role)

    $allowed = @('admin', 'editor', 'viewer')
    return $Role -in $allowed
}

Test-AllowedRole 'editor'
Test-AllowedRole 'guest'
