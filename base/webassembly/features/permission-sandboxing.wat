(module
  ;; Host sandbox mediates every I/O import and enforces granted permissions.
  (import "sandbox" "readFile" (func $readFile (param i32 i32) (result i32)))
  (import "sandbox" "fetchUrl" (func $fetchUrl (param i32 i32) (result i32)))

  (memory (export "memory") 1)
  (data (i32.const 0)  "./config.json")
  (data (i32.const 32) "https://example.com")

  (func (export "checkPermissions") (result i32 i32)
    ;; Granted --allow-read=./config.json succeeds (>= 0 bytes read).
    (call $readFile (i32.const 0) (i32.const 13))
    ;; Omitted --allow-net returns PermissionDenied error code from host.
    (call $fetchUrl (i32.const 32) (i32.const 19)))
)
