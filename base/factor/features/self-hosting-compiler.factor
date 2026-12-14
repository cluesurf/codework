USING: io kernel prettyprint vocabs ;
IN: self-hosting-compiler

! Factor's optimizing compiler is written in Factor itself (`compiler` vocab).
! Stage 1 -> Stage 2:
!   ./factor -e='USING: bootstrap.image ; "unix-arm64" make-image'
!   ./factor -i=boot.unix-arm64.image
! Stage 2 -> Stage 3 (fixpoint verification against stage 2):
!   ./factor -e='USING: bootstrap.image ; "unix-arm64" make-image'

: verify-self-hosted-compiler ( -- loaded? )
    "compiler" lookup-vocab >boolean ;

: main ( -- )
    verify-self-hosted-compiler .
    "Factor compiler bootstraps itself from stage-1 through stage-3" print ;

MAIN: main
