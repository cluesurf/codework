// Transpile to readable C++ via: mlir-translate --mlir-to-cpp greet.mlir
module {
  emitc.include <"string">
  emitc.func @greet(%name: !emitc.opaque<"std::string">) -> !emitc.opaque<"std::string"> {
    %hello = emitc.constant #emitc.opaque<"std::string(\"Hello, \")"> : !emitc.opaque<"std::string">
    %bang = emitc.constant #emitc.opaque<"std::string(\"!\")"> : !emitc.opaque<"std::string">
    %part = emitc.add %hello, %name : (!emitc.opaque<"std::string">, !emitc.opaque<"std::string">) -> !emitc.opaque<"std::string">
    %full = emitc.add %part, %bang : (!emitc.opaque<"std::string">, !emitc.opaque<"std::string">) -> !emitc.opaque<"std::string">
    emitc.return %full : !emitc.opaque<"std::string">
  }
}
