xquery version "3.1";

let $items := ("Ada", "Lin")
return
  <article>
    <h1>Contributors</h1>
    <ul>{
      for $item in $items
      return <li>{$item}</li>
    }</ul>
  </article>
