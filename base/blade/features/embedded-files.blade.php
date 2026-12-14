{{-- Baked into compiled PHP at build time via `php artisan view:cache` --}}
@section('version')
1.4.0
@endsection

@php
  $version = trim($__env->yieldContent('version'));
@endphp

<p>Version: {{ $version }}</p>
