final class GraphNode {
  public ?GraphNode $next = null;

  public function __construct(public string $value) {}
}

function makeOrphanCycle(): (WeakRef<GraphNode>, WeakRef<GraphNode>) {
  $orphanA = new GraphNode('orphanA');
  $orphanB = new GraphNode('orphanB');
  $orphanA->next = $orphanB;
  $orphanB->next = $orphanA;
  return tuple(new WeakRef($orphanA), new WeakRef($orphanB));
}

<<__EntryPoint>>
function main(): void {
  $head = new GraphNode('head');
  $head->next = new GraphNode('middle');
  $head->next->next = new GraphNode('tail');

  list($weakA, $weakB) = makeOrphanCycle();
  \gc_collect_cycles();

  echo ($head->next?->next?->value ?? '') . "\n";
  echo (!$weakA->valid() && !$weakB->valid() ? 'reclaimed' : 'alive') . "\n";
}
