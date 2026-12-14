module nominal_compatibility;
    typedef struct {
        int id;
    } account_t;

    typedef struct {
        int id;
    } customer_t;

    function automatic string close_account(account_t account);
        return $sformatf("closed-%0d", account.id);
    endfunction

    initial begin
        automatic account_t account = '{id: 1};
        automatic customer_t customer = '{id: 1};
        $display("%s", close_account(account));
        // Passing customer to close_account(customer) is a compile-time type error.
        $display("customer id = %0d", customer.id);
    end
endmodule
