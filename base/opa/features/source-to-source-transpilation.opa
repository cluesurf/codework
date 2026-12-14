// Transpile typed Opa source to readable Node.js JavaScript and execute it:
//   opa source-to-source-transpilation.opa -o greet.js
//   node greet.js

function string greet(string name) {
  "Hello, {name}!"
}

println(greet("Ada"));
