xquery version "3.1";

declare function local:total-characters($words as xs:string*) as xs:integer {
  sum(
    for $word in $words
    return string-length($word)
  ) => xs:integer()
};

(
  local:total-characters(("ant", "bear", "cat")),
  local:total-characters(())
)
