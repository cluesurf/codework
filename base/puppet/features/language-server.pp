# Inspected by puppet-languageserver for hover signature and go-to-definition
function greet(String $name) >> String {
  "Hello, ${name}!"
}

$message = greet('Ada')
