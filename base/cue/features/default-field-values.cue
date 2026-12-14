// Star-marked disjunctions (*default | type) supply default field values unless overridden.
#ServerOptions: {
	host: *"localhost" | string
	port: *8080 | int
	tls:  *false | bool
}

customServer: #ServerOptions & {
	port: 9000
} // {host: "localhost", port: 9000, tls: false}
