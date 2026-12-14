function compute-net-total {
    param([int]$GrossAmount, [int]$DiscountAmount)

    ${gross-amount} = $GrossAmount
    ${discount-amount} = $DiscountAmount
    return ${gross-amount} - ${discount-amount}
}

compute-net-total 100 15
compute-net-total 40 0
