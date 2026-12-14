xquery version "3.1";

(: XQuery escapes quotes by doubling "" and newline via character reference &#10; :)
let $greeting := "Hello, ""world""&#10;"
return map {
  "greeting": $greeting,
  "length": string-length($greeting),
  "ends-with-newline": ends-with($greeting, codepoints-to-string(10))
}
