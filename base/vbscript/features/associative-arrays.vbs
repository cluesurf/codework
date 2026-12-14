Dim scores
Set scores = CreateObject("Scripting.Dictionary")
scores.Add "ada", 95
scores.Add "lin", 88
scores.Add "sam", 91
scores("lin") = 92
WScript.Echo scores("lin") ' Prints 92
