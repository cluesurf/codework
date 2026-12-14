ActiveValue() : int =
    <# Outer block comment disabling experimental code
        <# Inner nested block comment: Disabled := 99 #>
        Still commented out inside the outer block
    #>
    42

RunActiveValue() : int =
    ActiveValue()
