// Run the built-in `cue lsp` server for hover types and go-to-definition in any LSP editor.
package demo

// #Greet formats a greeting for the given name.
#Greet: {
	name:    string
	message: "Hello, \(name)!"
}

greeting: (#Greet & {name: "Ada"}).message // "Hello, Ada!"
