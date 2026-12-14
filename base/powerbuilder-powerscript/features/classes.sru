global type n_bank_account from nonvisualobject
end type

type variables
string is_owner
decimal{2} idc_balance
end variables

public function decimal of_deposit (decimal adc_amount);
idc_balance += adc_amount
RETURN idc_balance
end function

// Separate instances maintain independent balances
n_bank_account lnv_ada, lnv_ben
lnv_ada = CREATE n_bank_account
lnv_ben = CREATE n_bank_account
lnv_ada.of_deposit(50.00)
