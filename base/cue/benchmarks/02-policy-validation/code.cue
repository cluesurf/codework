package policy

import "strings"

#ServicePolicy: {
	environment:  "dev" | "prod"
	port:         int & >=1 & <=65535
	replicas:     int & >=1
	runAsNonRoot: true
	runAsUser:    int & >0
	imageTag:     string & !=""

	if environment == "prod" {
		replicas: >=2
	}
}

#Candidate: {
	environment:  string
	port:         int
	replicas:     int
	runAsNonRoot: bool
	runAsUser:    int
	imageTag:     string
}

#EvaluatePolicy: {
	input: #Candidate

	portValid:     input.port >= 1 && input.port <= 65535
	replicasValid: input.replicas >= 1 && (input.environment != "prod" || input.replicas >= 2)
	userValid:     input.runAsNonRoot && input.runAsUser > 0
	tagValid:      len(strings.TrimSpace(input.imageTag)) > 0

	valid: portValid && replicasValid && userValid && tagValid
}
