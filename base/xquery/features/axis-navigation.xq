xquery version "3.1";

let $company :=
  <company>
    <department name="Eng">
      <person>Ada</person>
      <person>Ben</person>
    </department>
  </company>
let $ben := $company//person[. = "Ben"]
return map {
  "department": string($ben/parent::department/@name),
  "preceding-person": string($ben/preceding-sibling::person[1])
}
