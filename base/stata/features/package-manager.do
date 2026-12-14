// Stata package manifest (hello-demo.pkg) installed via built-in net/ssc
// v 3
// d hello-demo: minimal Stata package
// f hello_demo.ado

net from "https://example.org/stata/hello-demo/"
net describe hello-demo
net install hello-demo, replace
hello_demo
