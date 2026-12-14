{* Formatted deterministically with 2-space tag indentation *}
{function name=greet}
  Hello, {$name|escape}!
{/function}

<section>
  <p>{greet name="Ada"}</p>
</section>
