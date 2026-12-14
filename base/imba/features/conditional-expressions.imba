def weatherTier temp
	const tier = if temp >= 30
		"hot"
	elif temp >= 15
		"mild"
	else
		"cold"
	tier

console.log(weatherTier(32), weatherTier(20), weatherTier(5))
