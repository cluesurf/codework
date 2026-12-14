xquery version "3.1";

let $is-ready as xs:boolean := true()
let $has-error as xs:boolean := false()
return map {
  "ready-and-clean": $is-ready and not($has-error),
  "blocked": not($is-ready) or $has-error,
  "compare": false() or (3 > 5),
  "is-boolean": $is-ready instance of xs:boolean,
  "int-is-boolean": 1 instance of xs:boolean
}
