LOCAL scores
scores = CREATEOBJECT("Collection")
scores.Add(95, "ada")
scores.Add(88, "lin")
scores.Add(91, "sam")

scores.Remove("lin")
scores.Add(92, "lin")
? scores.Item("lin")  && 92
