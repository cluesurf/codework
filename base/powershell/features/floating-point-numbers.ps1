function Get-CircleArea {
    param([double]$Radius)
    return 3.141592653589793 * $Radius * $Radius
}

$area = Get-CircleArea 2.5
$infinity = 1.0 / 0.0
$notANumber = 0.0 / 0.0

$area
[double]::IsPositiveInfinity($infinity)
[double]::IsNaN($notANumber)
$notANumber -ne $notANumber
