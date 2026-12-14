xquery version "3.1";

let $first := "Ada"
let $last := "Lovelace"
let $full-name := $first || " " || $last
let $version := "v" || "2"
return ($full-name, $version)
