/* Built-in Opa package manifest (opa.conf):
     hello.demo:
       import stdlib.core.console
       src/main.opa

   Build cleanly with the built-in compiler and package resolver:
     opa --conf opa.conf -o hello-demo.js
*/
package hello.demo

function void main() {
  println("hello-demo built cleanly");
}

main();
