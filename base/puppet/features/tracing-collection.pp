# Reachable catalog structure survives while scoped temporaries are reclaimed by Ruby's tracing GC
$tail   = { 'name' => 'tail', 'next' => undef }
$middle = { 'name' => 'middle', 'next' => $tail }
$head   = { 'name' => 'head', 'next' => $middle }

with({ 'name' => 'orphanA' }, { 'name' => 'orphanB' }) |$a, $b| {
  $_temporary = [$a, $b]
}

notice($head['next']['next']['name'])
