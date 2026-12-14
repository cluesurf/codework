var value = "42"

if $true {
    var value = (num $value)
    if $true {
        var value = (* $value 2)
        put $value
    }
}
