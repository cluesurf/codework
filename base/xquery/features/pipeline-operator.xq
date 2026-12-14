xquery version "3.1";

declare function local:capitalize($word as xs:string) as xs:string {
  upper-case(substring($word, 1, 1)) || lower-case(substring($word, 2))
};

declare function local:normalize-name($raw as xs:string) as xs:string {
  $raw
    => normalize-space()
    => tokenize(" ")
    => for-each(local:capitalize#1)
    => string-join(" ")
};

local:normalize-name(" ada lovelace ")
