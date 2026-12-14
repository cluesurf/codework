xquery version "3.1";

declare function local:lookup-updated-score($name as xs:string) as xs:integer? {
  let $scores := map {
    "ada": 95,
    "lin": 88,
    "sam": 91
  }
  let $updated := map:put($scores, "lin", 92)
  return $updated($name)
};

(
  local:lookup-updated-score("lin"),
  local:lookup-updated-score("ada")
)
