{$untrusted = '<script>alert(1)</script>'}
{$href = 'javascript:alert(1)'}
<p>{$untrusted|escape:'html'}</p>
{if $href|regex_replace:'/^(https?:\/\/)/i':'' != $href}
  <a href="{$href|escape:'html'}">Link</a>
{else}
  <a href="#blocked">Link</a>
{/if}
