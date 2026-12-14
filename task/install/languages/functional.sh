# Functional, BEAM, Lisp, array, and proof assistant toolchains.

CURRENT_FAMILY="functional"

#                slug           probe      brew                   apt           dnf          pacman
register_package acl2           acl2       acl2                   acl2          -            -
register_package acsl           frama-c    opam:frama-c           frama-c       opam:frama-c opam:frama-c
register_package agda           agda       agda                   agda          -            agda
register_package alloy          alloy      alloy                  -             -            -
register_package apl            apl        gnu-apl                gnu-apl       gnu-apl      -
register_package bend-1         bend       cargo:bend-lang        cargo:bend-lang cargo:bend-lang cargo:bend-lang
register_package bqn            bqn        -                      -             -            cbqn
register_package common-lisp    sbcl       sbcl                   sbcl          sbcl         sbcl
register_package dafny          dafny      dafny                  dotnet:dafny  dotnet:dafny dotnet:dafny
register_package elixir         elixir     elixir                 elixir        elixir       elixir
register_package elm            elm        elm                    npm:elm       npm:elm      npm:elm
register_package erlang         erl        erlang                 erlang        erlang       erlang
register_package forth          gforth     gforth                 gforth        gforth       gforth
register_package fstar          fstar.exe  opam:fstar             opam:fstar    opam:fstar   opam:fstar
register_package idris-2        idris2     idris2                 -             -            idris2
register_package isabelle-hol   isabelle   brew:cask:isabelle     -             -            -
register_package j              ijconsole  brew:cask:j            -             -            -
register_package kani           kani       cargo:kani-verifier    cargo:kani-verifier cargo:kani-verifier cargo:kani-verifier
register_package koka           koka       koka                   -             -            -
register_package lisp           clisp      clisp                  clisp         clisp        clisp
register_package maude          maude      -                      maude         Maude        -
register_package menhir         menhir     menhir                 menhir        opam:menhir  opam:menhir
register_package minizinc       minizinc   minizinc               minizinc      -            minizinc
register_package ml             polyc      polyml                 polyml        polyml       polyml
register_package ocaml          ocamlopt   ocaml                  ocaml         ocaml        ocaml
register_package promela        spin       spin                   spin          -            -
register_package purescript     purs       purescript             npm:purescript npm:purescript npm:purescript
register_package quint          quint      npm:@informalsystems/quint npm:@informalsystems/quint npm:@informalsystems/quint npm:@informalsystems/quint
register_package racket         racket     brew:cask:racket       racket        racket       racket
register_package rocq           rocq       rocq                   coq           opam:rocq-prover coq
register_package scheme         chez       chezscheme             chezscheme    chez-scheme  chez-scheme
register_package smt-lib        z3         z3                     z3            z3           z3
register_package spin           spin       spin                   spin          -            -
register_package standard-ml    mlton      mlton                  mlton         -            -
register_package tlaplus        tlc        brew:cask:tla+-toolbox -             -            -
register_package tptp           vampire    vampire                -             -            -
register_package uiua           uiua       cargo:uiua             cargo:uiua    cargo:uiua   cargo:uiua
register_package unison         ucm        unison                 -             -            -
register_package why3           why3       opam:why3              why3          opam:why3    opam:why3

install_haskell() {
  if command -v ghcup >/dev/null 2>&1; then
    run_command ghcup install ghc
  else
    install_from_table ghc ghc ghc ghc
  fi
}

install_gleam() {
  case "$PACKAGE_MANAGER" in
    brew|pacman) install_from_table gleam - - gleam ;;
    *)
      command -v cargo >/dev/null 2>&1 || return 10
      run_command cargo install gleam
      ;;
  esac
}

install_lean() {
  if command -v elan >/dev/null 2>&1; then
    run_command elan toolchain install stable
  elif [ "$PACKAGE_MANAGER" = "brew" ] || [ "$PACKAGE_MANAGER" = "pacman" ]; then
    install_from_table elan-init - - elan-lean
  else
    run_command sh -c 'curl -fsSL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh'
  fi
}

install_moonbit() {
  run_command sh -c 'curl -fsSL https://cli.moonbitlang.com/install/unix.sh | bash'
}

register_custom haskell ghc   install_haskell "GHC via ghcup or system package"
register_custom gleam   gleam install_gleam   "Gleam via brew, pacman, or cargo"
register_custom lean    lean  install_lean    "Lean 4 via elan"
register_custom moonbit moon  install_moonbit "MoonBit via official installer"

register_manual nusmv   NuSMV "https://nusmv.fbk.eu/download.html"
register_manual roc     roc   "https://www.roc-lang.org/install"
register_manual verus   verus "https://github.com/verus-lang/verus/releases"
