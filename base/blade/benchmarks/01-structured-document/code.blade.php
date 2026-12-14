<article class="benchmark-card">
  <header>
    <h1>{{ $title }}</h1>
    <p class="constraint">{{ $constraint }}</p>
  </header>
  <table class="benchmark-table">
    <thead>
      <tr>
        <th>Language</th>
        <th class="numeric" style="text-align: right">Median (us)</th>
        <th class="numeric" style="text-align: right">Peak Memory (KB)</th>
        <th>Status</th>
      </tr>
    </thead>
    <tbody>
@foreach ($rows as $row)
      <tr>
        <td>{{ $row['language'] }}</td>
        <td class="numeric" style="text-align: right">{{ number_format($row['median_microseconds']) }}</td>
        <td class="numeric" style="text-align: right">{{ number_format($row['peak_memory_kilobytes']) }}</td>
        <td>{{ $row['status'] }}</td>
      </tr>
@endforeach
    </tbody>
  </table>
  <pre class="benchmark-code"><code>{{ $codeSnippet }}</code></pre>
  <p class="benchmark-math"><math display="block"><mtext>{{ $formula }}</mtext></math></p>
</article>
