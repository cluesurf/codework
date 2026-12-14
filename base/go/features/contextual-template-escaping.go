package main

import (
	"bytes"
	"fmt"
	"html/template"
)

func render(source, data string) string {
	tmpl := template.Must(template.New("t").Parse(source))
	var out bytes.Buffer
	_ = tmpl.Execute(&out, data)
	return out.String()
}

func main() {
	fmt.Println(render("<p>{{.}}</p>", "<b>x</b>"))
	fmt.Println(render("<a href='{{.}}'>", "javascript:alert(1)"))
}
