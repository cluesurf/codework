function greet(String $name, String $punctuation = '!') >> String {
  "Hello, ${name}${punctuation}"
}

$default_msg = greet('Ada')
$custom_msg  = greet('Ada', '?')
