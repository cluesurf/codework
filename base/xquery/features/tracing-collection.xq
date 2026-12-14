xquery version "3.1";

(: XQuery processors run on tracing-GC runtimes that reclaim unreachable node and map graphs :)
let $head := map {
  "value": "head",
  "next": map {
    "value": "middle",
    "next": map { "value": "tail" }
  }
}
let $orphan := map { "value": "orphan", "peer": map { "value": "temporary" } }
return $head?next?next?value
