USING: arrays coroutines kernel prettyprint ;
IN: fibers

: run-two-step-fiber ( -- outputs )
    [ drop "step1" *coyield "step2" *coyield ] cocreate
    [ *coresume ] [ *coresume ] bi 2array ;

run-two-step-fiber .  ! { "step1" "step2" }
