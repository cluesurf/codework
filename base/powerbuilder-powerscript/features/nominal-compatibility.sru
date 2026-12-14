type s_account from structure
    long id
end type

type s_customer from structure
    long id
end type

public function long of_close_account (s_account astr_account);
RETURN astr_account.id
end function

s_account lstr_acct
lstr_acct.id = 1
long ll_closed = of_close_account(lstr_acct)
