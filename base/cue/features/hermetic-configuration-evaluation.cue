// Pure CUE evaluation is strictly hermetic with zero ambient clock, env, or network reads.
package service

#ServiceConfig: {
	host:    string
	port:    int & >=1 & <=65535
	workers: int & >=1
}

serviceConfig: #ServiceConfig & {
	host:    "api.local"
	port:    8080
	workers: 4
}
