// Sibling fields inside a CUE struct reference one another directly within the same scope.
pkg: {
	name:    "app"
	version: "2.0"
	tag:     "\(name)-\(version)" // "app-2.0"
}
