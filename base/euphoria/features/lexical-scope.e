integer base = 10

function add_base(integer x)
    return x + base
end function

function caller()
    integer base = 100
    return add_base(5)
end function

printf(1, "%d\n", {caller()})
