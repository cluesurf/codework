{* Smarty language server provides hover info and jump-to-definition *}
{function name=greet name="Ada"}
  Hello, {$name|escape}!
{/function}

{greet name="Ada"}
