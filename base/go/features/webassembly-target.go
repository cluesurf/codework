package main

// Compile to WebAssembly: GOOS=wasip1 GOARCH=wasm go build -buildmode=c-shared -o add.wasm .
//go:wasmexport add
func add(a, b int32) int32 {
	return a + b
}

func main() {}
