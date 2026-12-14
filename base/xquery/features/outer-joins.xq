xquery version "3.1";

let $departments := (
  <department id="10" name="Eng"/>,
  <department id="20" name="Ops"/>,
  <department id="30" name="Legal"/>
)
let $people := (
  <person id="1" name="Ada" department-id="10"/>,
  <person id="2" name="Ben" department-id="20"/>
)
for $department in $departments
for $person allowing empty in $people[@department-id = $department/@id]
return [
  string($department/@name),
  if (exists($person)) then string($person/@name) else ()
]
