{* Guard non-positive input with fallback; host PHP catches plugin exceptions *}
{function name=parsePositive}
  {$num = (int)$text}
  {if $num <= 0}
    0
  {else}
    {$num}
  {/if}
{/function}

{parsePositive text="-4"}, {parsePositive text="12"}
