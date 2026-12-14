{function name=connect host="" port=80 tls=false}
  {if $tls}https{else}http{/if}://{$host}:{$port}
{/function}

{connect tls=true port=443 host="example.com"}
