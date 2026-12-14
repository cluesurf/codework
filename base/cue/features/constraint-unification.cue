// Unification combines compatible bounds monotonically and rejects conflicting concrete values.
#PortSchema: {
	port: int & >=1024 & <=65535
}

validConfig: #PortSchema & {port: 8080} // {port: 8080}

// Unifying conflicting concrete values yields a conflict error instead of overwriting:
// conflictingConfig: {port: 8080} & {port: 9090} -> _|_
