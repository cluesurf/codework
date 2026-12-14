Local $temp = 22
Local Const $tier = ($temp >= 30) ? "hot" : (($temp >= 15) ? "mild" : "cold")
ConsoleWrite($tier & @CRLF) ; Prints mild
