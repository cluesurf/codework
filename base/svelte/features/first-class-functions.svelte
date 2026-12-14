<script lang="ts">
  const addOne = (n: number) => n + 1;
  const square = (n: number) => n * n;
  const ops = [addOne, square];
  const result = ops.reduce((acc, fn) => fn(acc), 3);
</script>

<p>{result}</p>
