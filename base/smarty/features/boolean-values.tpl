{$isReady = true}
{$hasError = false}
{if $isReady && !$hasError}true{else}false{/if}
{if !$isReady || $hasError}true{else}false{/if}
{if 1 === true}equal{else}distinct{/if}
