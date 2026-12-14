// `cue mod tidy` pins dependency versions in cue.mod/module.cue with registry checksums.
module: "example.com/locked-app@v0"
language: {
	version: "v0.11.0"
}
deps: {
	"example.com/helper-lib@v1": {
		v: "v1.0.0"
	}
}
