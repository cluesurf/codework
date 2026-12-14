function New-Adder {
    param([int]$Step)

    return {
        param([int]$Value)
        return $Value + $Step
    }.GetNewClosure()
}

$addFive = New-Adder 5
& $addFive 7

$addTen = New-Adder 10
& $addTen 3
