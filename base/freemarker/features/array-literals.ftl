<#assign primes = [2, 3, 5, 7, 11]>
<#assign count = primes?size>
<#assign head = primes?first>
<#assign tail = primes?last>
(${count}, ${head}, ${tail})
