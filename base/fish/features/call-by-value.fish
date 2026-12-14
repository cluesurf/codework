function add_ten_locally --argument-names amount
    set amount (math "$amount + 10")
    echo $amount
end

set -l price 50
set -l returned (add_ten_locally $price)
echo "returned=$returned price=$price"
