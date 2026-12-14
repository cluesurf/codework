; COM objects in AutoIt are deterministically reference-counted
Local $first = ObjCreate("Scripting.Dictionary")
$first.Add("label", "alpha")
Local $second = $first
$first = 0 ; object stays alive while $second holds a reference
ConsoleWrite($second.Item("label") & @CRLF)
$second = 0 ; last reference dropped -> released immediately
