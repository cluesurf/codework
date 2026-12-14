USING: math tools.test ;
IN: built-in-test-blocks

: add ( a b -- sum )
    + ;

! Built-in unit test discovered and executed by `tools.test`
{ 5 } [ 2 3 add ] unit-test
