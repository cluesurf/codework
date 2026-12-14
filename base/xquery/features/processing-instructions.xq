xquery version "3.1";

let $doc := document {
  <?page-break mode="always"?>,
  <section>Overview</section>
}
let $instruction := $doc/processing-instruction(page-break)
return map {
  "target": local-name($instruction),
  "data": string($instruction)
}
