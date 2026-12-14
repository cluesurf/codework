/**
 * @name Hello demo query
 * @id hello-demo/greeting
 * @kind table
 */
// Pack manifest qlpack.yml: name: hello-demo, version: 0.1.0
// Build with: codeql pack install && codeql query compile hello.ql
module HelloDemo {
  string status() { result = "hello-demo ready" }
}

select HelloDemo::status()
