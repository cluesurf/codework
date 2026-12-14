{* Smarty compiles .tpl templates into cached PHP source files *}
{function name=greet}
  Hello, {$name|escape}!
{/function}

{greet name="Ada"}
