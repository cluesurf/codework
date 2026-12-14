function New-Greeting {
    $word = $(echo hello)
    $greeting = "$word world"
    return $greeting
}

$inlineGreeting = "$(echo hello) world"
New-Greeting
$inlineGreeting
