xquery version "3.1";

module namespace bench = "https://code.surf/benchmark";

declare function bench:filter-fast-passes($suite as element(suite)) as element(row)* {
  for $record in $suite/record
  where $record/@status = "pass"
    and xs:integer($record/median_microseconds) < 50000
  order by
    xs:integer($record/median_microseconds) ascending,
    string($record/@language) ascending,
    string($record/@benchmark) ascending
  return
    <row
      language="{$record/@language}"
      benchmark="{$record/@benchmark}"
      median_microseconds="{$record/median_microseconds}"/>
};
