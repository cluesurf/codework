// Compile to WebAssembly with Kotlin/Wasm:
// ./gradlew wasmJsBrowserProductionWebpack
@OptIn(ExperimentalJsExport::class)
@JsExport
fun add(a: Int, b: Int): Int = a + b
