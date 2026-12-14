param temp int = 22

var tier = temp >= 30 ? 'hot' : temp >= 15 ? 'mild' : 'cold'

output weatherTier string = tier
