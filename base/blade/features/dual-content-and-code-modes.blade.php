@php
  $items = ['Ada', 'Lin'];
@endphp

<h1>Team Roster</h1>

<ul>
  @foreach ($items as $item)
    <li>{{ $item }}</li>
  @endforeach
</ul>
