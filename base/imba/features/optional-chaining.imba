def readCity user
	user?.profile?.city ?? "unknown"

console.log(readCity({profile: {city: "Berkeley"}}), readCity({}))
