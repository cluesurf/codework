<script lang="ts">
  const user = {
    name: 'Ada',
    role: 'admin',
    greet() {
      return `Hello, ${this.name}`;
    }
  };
</script>

<p>{user.greet()}</p>
