$binary = 0b101010
$hex = 0x2A
# PowerShell has native binary (0b) and hex (0x) literals; octal uses [Convert].
$octal = [Convert]::ToInt32('52', 8)

($binary -eq 42) -and ($octal -eq 42) -and ($hex -eq 42)
"$binary, $octal, $hex"
