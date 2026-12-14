{{-- resources/views/components/user-badge.blade.php --}}
@props(['name', 'active' => false])

<div @class(['badge', 'active' => $active])>
  <span>{{ $name }}</span>
</div>
