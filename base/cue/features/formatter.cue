// Format any CUE file deterministically into canonical style with `cue fmt formatter.cue`.
package demo

#Greet: {
	name:    string
	message: "Hello, \(name)!"
}

greeting: (#Greet & {name: "Ada"}).message // "Hello, Ada!"
