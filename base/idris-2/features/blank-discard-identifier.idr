module BlankDiscardIdentifier

secondValue : (a, b) -> b
secondValue (_, second) = second

numberResult : Int
numberResult = secondValue (10, 42)

textResult : String
textResult = secondValue ("skip", "keep")
