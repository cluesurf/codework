Dim host, result
Set host = CreateObject("MSScriptControl.ScriptControl")
host.Language = "VBScript"
result = host.Eval("6 * 7")
WScript.Echo result ' Prints 42
Set host = Nothing
