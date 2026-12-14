@inject('defaultAllocator', 'App\Support\TagAllocator')

@php
  $allocateTag = fn (string $name): string =>
    app('tag.allocator')->allocate($name);

  $previous = app('tag.allocator');
  app()->instance('tag.allocator', $countingAllocator);
  $tag = $allocateTag('release');
  app()->instance('tag.allocator', $previous);
@endphp

<span class="tag">{{ $tag }}</span>
