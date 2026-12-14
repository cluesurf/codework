xquery version "3.1";

let $snippet :=
  <snippet>
    <title>A &amp; B</title>
    <formula><![CDATA[x < y && y > 0]]></formula>
  </snippet>
return map {
  "title": string($snippet/title),
  "formula": string($snippet/formula)
}
