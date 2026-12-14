xquery version "3.1";

module namespace bench = "https://code.surf/benchmark";

declare function bench:compute-median($values as xs:integer+) as xs:double {
  let $sorted := sort($values)
  let $count := count($sorted)
  let $middle := $count idiv 2
  return
    if ($count mod 2 = 1) then
      xs:double($sorted[$middle + 1])
    else
      ($sorted[$middle] + $sorted[$middle + 1]) div 2
};

declare function bench:group-passing-by-language($suite as element(suite)) as element(summary)* {
  let $summaries :=
    for $record in $suite/record
    where $record/@status = "pass"
    let $language := string($record/@language)
    group by $language
    let $durations := for $entry in $record return xs:integer($entry/median_microseconds)
    let $pass_count := count($durations)
    let $average := avg($durations)
    let $median := bench:compute-median($durations)
    return
      <summary
        language="{$language}"
        pass_count="{$pass_count}"
        average_microseconds="{$average}"
        median_microseconds="{$median}"/>
  for $summary in $summaries
  order by
    xs:double($summary/@average_microseconds) ascending,
    string($summary/@language) ascending
  return $summary
};
