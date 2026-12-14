xquery version "3.1";

let $people := (
  <person id="1" name="Ada" department-id="10"/>,
  <person id="2" name="Ben" department-id="20"/>,
  <person id="3" name="Cam" department-id="10"/>
)
let $departments := (
  <department id="10" name="Eng"/>,
  <department id="20" name="Ops"/>
)
for $person in $people
for $department in $departments
where $person/@department-id = $department/@id
order by xs:integer($person/@id) ascending
return [string($person/@name), string($department/@name)]
