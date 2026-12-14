package service

dev: #DevService

prod: #ProdService

customProd: #ProdService & {
	replicas:      5
	port:          9090
	memoryLimitMb: 4096
	healthcheck: {
		path: "/readyz"
	}
}

checks: {
	devName:         dev.name & "web-api"
	devReplicas:     dev.replicas & 1
	devPort:         dev.port & 8080
	devMemory:       dev.memoryLimitMb & 512
	devHealthPath:   dev.healthcheck.path & "/healthz"
	devHealthInt:    dev.healthcheck.intervalSeconds & 15
	prodReplicas:    prod.replicas & 3
	prodMemory:      prod.memoryLimitMb & 2048
	prodHealthInt:   prod.healthcheck.intervalSeconds & 5
	prodRetries:     prod.healthcheck.retries & 5
	customReplicas:  customProd.replicas & 5
	customPort:      customProd.port & 9090
	customMemory:    customProd.memoryLimitMb & 4096
	customPath:      customProd.healthcheck.path & "/readyz"
	customInterval:  customProd.healthcheck.intervalSeconds & 5
}

status: "pass"
