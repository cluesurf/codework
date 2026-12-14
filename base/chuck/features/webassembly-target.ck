// Compiled and executed in the browser via WebChucK (ChucK VM compiled to .wasm)
fun int add(int a, int b) {
    return a + b;
}

global int wasmResult;
add(20, 22) => wasmResult;
<<< wasmResult >>>; // 42
