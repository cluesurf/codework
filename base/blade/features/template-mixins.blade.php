{{-- resources/views/components/card.blade.php --}}
@props(['tag' => 'gold'])

@php
  $label = fn (): string => $tag;
@endphp

<div class="card">
  @include('partials.greet-mixin', ['label' => $label()])
</div>
