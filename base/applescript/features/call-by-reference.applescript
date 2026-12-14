property alpha : 10
property beta : 25

on swapValues(leftRef, rightRef)
    set saved to contents of leftRef
    set contents of leftRef to contents of rightRef
    set contents of rightRef to saved
end swapValues

swapValues(a reference to my alpha, a reference to my beta)
return {alpha, beta}
