{{-- Registered via Blade::directive('repeat', fn ($n) => "<?php for (\$i = 0; \$i < {$n}; \$i++): ?>") --}}
{{-- and Blade::directive('endrepeat', fn () => '<?php endfor; ?>') --}}
@php($total = 0)

@repeat(3)
  @php($total++)
@endrepeat

<p>Total: {{ $total }}</p>
