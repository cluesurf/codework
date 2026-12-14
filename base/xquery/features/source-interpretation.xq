xquery version "3.1";

(: Execute directly with zero build artifacts: basex hello.xq :)
let $name := "Ada"
let $message := "Hello, " || $name || "!"
return $message
