xquery version "3.1";

module namespace bench = "https://code.surf/benchmark";

declare function bench:expand(
  $edges as element(edge)*,
  $frontier as xs:string*,
  $depths as map(xs:string, xs:integer),
  $depth as xs:integer
) as map(xs:string, xs:integer) {
  if (empty($frontier)) then
    $depths
  else
    let $next := distinct-values(
      for $edge in $edges
      where string($edge/@source) = $frontier
        and not(map:contains($depths, string($edge/@target)))
      return string($edge/@target)
    )
    let $updated := fold-left(
      $next,
      $depths,
      function($accumulator, $target) { map:put($accumulator, $target, $depth) }
    )
    return bench:expand($edges, $next, $updated, $depth + 1)
};

declare function bench:traverse-dependencies-with-machine(
  $suite as element(suite),
  $start_language as xs:string
) as element(reachable)* {
  let $assignment := $suite/language_machines/assignment[@language = $start_language][1]
  let $machine := $suite/machines/machine[@machine_id = $assignment/@machine_id][1]
  let $depths := bench:expand(
    $suite/dependencies/edge,
    ($start_language),
    map { $start_language: 0 },
    1
  )
  for $target in map:keys($depths)
  where $target != $start_language
  let $minimum_depth := $depths($target)
  order by $minimum_depth ascending, $target ascending
  return
    <reachable
      source_language="{$start_language}"
      host="{$machine/@host}"
      architecture="{$machine/@architecture}"
      target_language="{$target}"
      minimum_depth="{$minimum_depth}"/>
};
