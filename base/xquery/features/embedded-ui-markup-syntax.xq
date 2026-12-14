xquery version "3.1";

declare function local:user-badge(
  $name as xs:string,
  $active as xs:boolean
) as element(div) {
  let $class-name := if ($active) then "badge" else "badge inactive"
  return <div class="{$class-name}"><span>{$name}</span></div>
};

serialize(local:user-badge("Ada", true()))
