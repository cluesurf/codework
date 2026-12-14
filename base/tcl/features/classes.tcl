oo::class create BankAccount {
    variable owner balance
    constructor {name initial} {
        set owner $name
        set balance $initial
    }
    method deposit {amount} {
        incr balance $amount
        return $balance
    }
    method balance {} { return $balance }
}

set first [BankAccount new "Ada" 100]
set second [BankAccount new "Lin" 200]
puts "first=[$first deposit 50] second=[$second balance]"
