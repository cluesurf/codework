{$divisor = 0}
{$dividend = 10}
{$probeCount = 0}
{$divResult = ($divisor != 0 && ($dividend % $divisor == 0))}
{$orResult = (true || ($probeCount = $probeCount + 1))}
<p>div={$divResult|intval}, probes={$probeCount}</p>
