<script lang="ts">
  class Thermostat {
    #targetTemp = $state(20);
    log = $state<string[]>([]);

    get targetTemp(): number { return this.#targetTemp; }
    set targetTemp(next: number) {
      this.log.push(`${this.#targetTemp}->${next}`);
      this.#targetTemp = next;
    }
  }

  const unit = new Thermostat();
  unit.targetTemp = 22;
  unit.targetTemp = 19;
</script>

<p>{unit.log.join(', ')}</p>
