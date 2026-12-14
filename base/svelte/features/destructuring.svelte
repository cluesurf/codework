<script lang="ts">
  const point = { x: 3, y: 4 };
  const pair: [string, number] = ['Ada', 42];

  const { x, y } = point;
  const [name, score] = pair;
</script>

<p>({x}, {y}) - {name}: {score}</p>
