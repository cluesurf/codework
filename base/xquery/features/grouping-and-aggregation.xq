xquery version "3.1";

let $salaries := (
  <entry department="Eng" salary="100"/>,
  <entry department="Eng" salary="140"/>,
  <entry department="Ops" salary="90"/>,
  <entry department="Ops" salary="110"/>
)
for $entry in $salaries
let $department := string($entry/@department)
group by $department
let $headcount := count($entry)
let $total-salary := sum($entry/@salary ! xs:integer(.))
where $total-salary > 200
return [$department, $headcount, $total-salary]
