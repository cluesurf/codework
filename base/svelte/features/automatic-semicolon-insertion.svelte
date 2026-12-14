<script lang="ts">
  function formatTotal(price: number, tax: number): number {
    const subtotal = price
    const grand = subtotal + tax
    return grand
  }

  const due = formatTotal(20, 3)
</script>

<p>{due}</p>
