<script lang="ts">
  const makeAdder = (step: number) => (value: number) => value + step;
  const addFive = makeAdder(5);
</script>

<p>{addFive(7)}</p>
