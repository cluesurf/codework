xquery version "3.1";

declare function local:is-weekend($day as xs:string) as xs:boolean {
  switch ($day)
    case "Sat"
    case "Sun" return true()
    default return false()
};

(
  local:is-weekend("Sat"),
  local:is-weekend("Sun"),
  local:is-weekend("Mon")
)
