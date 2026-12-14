{* Template blocks and named functions act as independently addressable submodules *}
{block name="math"}
  {function name=square}{$x * $x}{/function}
{/block}

{block name="math_test"}
  {square x=7}
{/block}
