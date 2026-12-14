// Inline struct literals construct key-value mappings with direct bracket or dot lookup.
ports: {
	http:  80
	https: 443
	ssh:   22
}

httpsPort: ports["https"] // 443
sshPort:   ports["ssh"]   // 22
