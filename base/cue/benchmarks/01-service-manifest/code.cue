package service

#Healthcheck: {
	path:            *"/healthz" | (string & !="")
	intervalSeconds: int & >0
	timeoutSeconds:  *2 | (int & >0)
	retries:         int & >0
}

#ServiceManifest: {
	name:          *"web-api" | (string & !="")
	environment:   "dev" | "prod"
	port:          *8080 | (int & >=1 & <=65535)
	replicas:      int & >=1
	memoryLimitMb: int & >=128
	healthcheck:   #Healthcheck
}

#DevService: #ServiceManifest & {
	environment:   "dev"
	replicas:      *1 | (int & >=1)
	memoryLimitMb: *512 | (int & >=128)
	healthcheck: {
		intervalSeconds: *15 | (int & >0)
		retries:         *3 | (int & >0)
	}
}

#ProdService: #ServiceManifest & {
	environment:   "prod"
	replicas:      *3 | (int & >=2)
	memoryLimitMb: *2048 | (int & >=512)
	healthcheck: {
		intervalSeconds: *5 | (int & >0)
		retries:         *5 | (int & >=3)
	}
}
