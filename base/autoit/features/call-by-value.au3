Func AddTenLocally($amount)
    $amount = $amount + 10
    Return $amount
EndFunc

Local $price = 50
Local $updated = AddTenLocally($price)
ConsoleWrite($updated & ", " & $price & @CRLF) ; 60, 50
