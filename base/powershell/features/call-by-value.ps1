function Add-TenLocally {
    param([int]$Amount)

    $Amount = $Amount + 10
    return $Amount
}

$price = 50
$updated = Add-TenLocally $price
"returned=$updated caller=$price"
