{$log = []}
{$n = -5}
{if $n > 0}
  {append var="log" value="pos"}
{elseif $n == 0}
  {append var="log" value="zero"}
{else}
  {append var="log" value="neg"}
{/if}
{$log|implode:", "}
