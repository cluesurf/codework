xquery version "3.1";

declare function local:middle($triple as array(*)) as item()* {
  typeswitch ($triple)
    case array(*) return
      let $_ := $triple(1)
      let $second := $triple(2)
      let $_ := $triple(3)
      return $second
    default return ()
};

(
  local:middle([1, 42, 9]),
  local:middle(["a", "b", "c"])
)
