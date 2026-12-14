<script lang="ts">
  type Node = { name: string; next?: Node };
  const tail: Node = { name: 'tail' };
  const middle: Node = { name: 'middle', next: tail };
  const head: Node = { name: 'head', next: middle };

  (() => {
    const orphanA: Node = { name: 'a' };
    const orphanB: Node = { name: 'b', next: orphanA };
    orphanA.next = orphanB;
  })();
</script>

<p>{head.name} -> {head.next?.name} -> {head.next?.next?.name}</p>
