package policy

validDev: #ServicePolicy & {
	environment:  "dev"
	port:         8080
	replicas:     1
	runAsNonRoot: true
	runAsUser:    10001
	imageTag:     "v1.4.2"
}

validProd: #ServicePolicy & {
	environment:  "prod"
	port:         8443
	replicas:     3
	runAsNonRoot: true
	runAsUser:    10001
	imageTag:     "v1.4.2"
}

evalValidDev: #EvaluatePolicy & {
	input: validDev
	valid: true
}

evalValidProd: #EvaluatePolicy & {
	input: validProd
	valid: true
}

evalInvalidPortLow: #EvaluatePolicy & {
	input: {
		environment:  "prod"
		port:         0
		replicas:     3
		runAsNonRoot: true
		runAsUser:    10001
		imageTag:     "v1.4.2"
	}
	portValid: false
	valid:     false
}

evalInvalidPortHigh: #EvaluatePolicy & {
	input: {
		environment:  "prod"
		port:         70000
		replicas:     3
		runAsNonRoot: true
		runAsUser:    10001
		imageTag:     "v1.4.2"
	}
	portValid: false
	valid:     false
}

evalInvalidProdReplicas: #EvaluatePolicy & {
	input: {
		environment:  "prod"
		port:         8080
		replicas:     1
		runAsNonRoot: true
		runAsUser:    10001
		imageTag:     "v1.4.2"
	}
	replicasValid: false
	valid:         false
}

evalInvalidRootUser: #EvaluatePolicy & {
	input: {
		environment:  "prod"
		port:         8080
		replicas:     3
		runAsNonRoot: true
		runAsUser:    0
		imageTag:     "v1.4.2"
	}
	userValid: false
	valid:     false
}

evalInvalidEmptyTag: #EvaluatePolicy & {
	input: {
		environment:  "prod"
		port:         8080
		replicas:     3
		runAsNonRoot: true
		runAsUser:    10001
		imageTag:     ""
	}
	tagValid: false
	valid:    false
}

status: "pass"
