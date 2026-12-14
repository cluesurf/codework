<section class="run-panel" data-theme="{{ $theme }}" data-state="{{ count($runs) === 0 ? 'empty' : 'populated' }}">
@forelse ($runs as $run)
  @if ($loop->first)
  <ul class="run-list">
  @endif
    <li class="run-item">
      <span>{{ $run['language'] }}</span>
      <span class="numeric">{{ number_format($run['median_microseconds']) }} us</span>
      <span @class(['status-badge', 'status-pass' => $run['status'] === 'pass', 'status-fail' => $run['status'] === 'fail']) data-status="{{ $run['status'] }}">{{ $run['status'] }}</span>
    </li>
  @if ($loop->last)
  </ul>
  @endif
@empty
  <div class="empty-state">
    <span>No benchmark runs recorded</span>
    <span class="status-badge status-empty" data-status="empty">empty</span>
  </div>
@endforelse
</section>
