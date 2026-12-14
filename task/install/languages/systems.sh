# Systems, native, and assembly toolchains.

CURRENT_FAMILY="systems"

#                slug           probe      brew                    apt            dnf            pacman
register_package 6502           ca65       cc65                    cc65           cc65           cc65
register_package ada            gnatmake   -                       gnat           gcc-gnat       gcc-ada
register_package algol-68       a68g       algol68g                algol68g       algol68g       -
register_package ats            patscc     ats2-postiats           ats2-lang      -              -
register_package basic          fbc        -                       -              -              freebasic
register_package c              clang      llvm                    clang          clang          clang
register_package c3             c3c        c3c                     -              -              -
register_package clipper        hbmk2      harbour                 -              -              -
register_package cobol          cobc       gnu-cobol               gnucobol       gnucobol       gnucobol
register_package cpp            clang++    llvm                    clang          clang          clang
register_package crystal        crystal    crystal                 -              -              crystal
register_package d              ldc2       ldc                     ldc            ldc            ldc
register_package delphi         fpc        fpc                     fp-compiler    fpc            fpc
register_package ebpf           clang      llvm                    clang          clang          clang
register_package eiffel         ec         eiffelstudio            -              -              -
register_package fasm           fasm       -                       fasm           -              fasm
register_package fortran        gfortran   gcc                     gfortran       gcc-gfortran   gcc-fortran
register_package futhark        futhark    futhark                 -              -              -
register_package gas            as         -                       binutils       binutils       binutils
register_package go             go         go                      golang-go      golang         go
register_package grain          grain      grain-lang/tap/grain    -              -              -
register_package hare           hare       -                       -              hare           hare
register_package inko           inko       inko                    -              -              -
register_package nasm           nasm       nasm                    nasm           nasm           nasm
register_package nim            nim        nim                     nim            nim            nim
register_package objective-c    clang      llvm                    clang          clang          clang
register_package pascal         fpc        fpc                     fp-compiler    fpc            fpc
register_package smalltalk      gst        gnu-smalltalk           gnu-smalltalk  gnu-smalltalk  -
register_package x86-64         gcc        gcc                     gcc            gcc            gcc
register_package yasm           yasm       yasm                    yasm           yasm           yasm
register_package z80            z80asm     z80asm                  z80asm         -              -
register_package zig            zig        zig                     -              zig            zig

install_rust() {
  if command -v rustup >/dev/null 2>&1; then
    run_command rustup toolchain install stable
  elif [ "$PACKAGE_MANAGER" = "brew" ]; then
    run_command brew install rustup
  else
    run_command sh -c 'curl --proto "=https" --tlsv1.2 -sSf https://sh.rustup.rs | sh'
  fi
}

install_odin() {
  install_from_table odin - - odin
}

install_v() {
  install_from_table vlang - - vlang
}

install_swift() {
  if [ "$OPERATING_SYSTEM" = "macos" ]; then
    run_command xcode-select --install
  elif [ "$PACKAGE_MANAGER" = "brew" ]; then
    run_command brew install swift
  else
    return 10
  fi
}

install_term() {
  if [ "$PACKAGE_MANAGER" = "brew" ]; then
    run_command brew install cluesurf/tool/term
  else
    run_command sh -c 'curl -fsSL https://term.surf/load | sh'
  fi
}

register_custom rust   rustc  install_rust  "Rust via rustup"
register_custom odin   odin   install_odin  "Odin via brew or pacman"
register_custom v      v      install_v     "V via brew or pacman"
register_custom swift  swiftc install_swift "Swift via Xcode CLT or brew"
register_custom term   term   install_term  "Term via cluesurf/tool/term or term.surf/load"

register_manual carbon carbon "https://github.com/carbon-language/carbon-lang"
register_manual mojo   mojo   "https://docs.modular.com/mojo/manual/get-started/"
register_manual vale   valec  "https://vale.dev/download"
