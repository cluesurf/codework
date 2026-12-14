{{-- resources/views/components/compute-net-total.blade.php --}}
@props(['grossAmount', 'discountAmount'])

@php
  $netTotal = $grossAmount - $discountAmount;
@endphp

<span class="net-total">{{ $netTotal }}</span>
{{-- Call site: <x-compute-net-total :gross-amount="120" :discount-amount="25" /> --}}
