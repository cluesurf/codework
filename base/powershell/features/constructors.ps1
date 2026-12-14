class Rectangle {
    [int]$Width
    [int]$Height
    [int]$Area

    Rectangle([int]$width, [int]$height) {
        if ($width -le 0 -or $height -le 0) {
            throw [ArgumentOutOfRangeException]::new('Dimensions must be positive')
        }
        $this.Width = $width
        $this.Height = $height
        $this.Area = $width * $height
    }
}

$rectangle = [Rectangle]::new(3, 6)
"$($rectangle.Width)x$($rectangle.Height)=$($rectangle.Area)"

try {
    [void][Rectangle]::new(-1, 4)
}
catch {
    "Rejected: $($_.Exception.Message)"
}
