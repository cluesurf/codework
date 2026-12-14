# Data, query, logic, scientific, infrastructure, markup, HDL/GPU, and contract toolchains.

CURRENT_FAMILY="data-domain"

#                slug                   probe             brew                       apt                     dnf                     pacman
register_package abap                   abaplint          npm:@abaplint/cli          npm:@abaplint/cli       npm:@abaplint/cli       npm:@abaplint/cli
register_package ansible                ansible-playbook  ansible                    ansible                 ansible                 ansible
register_package antlr                  antlr4            antlr                      antlr4                  antlr4                  antlr4
register_package apex                   sf                npm:@salesforce/cli        npm:@salesforce/cli     npm:@salesforce/cli     npm:@salesforce/cli
register_package asciidoc               asciidoctor       asciidoctor                asciidoctor             rubygem-asciidoctor     asciidoctor
register_package asn1                   asn1c             asn1c                      asn1c                   -                       -
register_package asyncapi               asyncapi          npm:@asyncapi/cli          npm:@asyncapi/cli       npm:@asyncapi/cli       npm:@asyncapi/cli
register_package avro                   avro-tools        avro-tools                 -                       -                       -
register_package bicep                  bicep             azure/bicep/bicep          -                       -                       -
register_package bison                  bison             bison                      bison                   bison                   bison
register_package cadence                flow              flow-cli                   -                       -                       -
register_package cairo                  scarb             scarb                      -                       -                       -
register_package capnproto              capnp             capnp                      capnproto               capnproto               capnproto
register_package cmake                  cmake             cmake                      cmake                   cmake                   cmake
register_package csv                    qsv               qsv                        cargo:qsv               cargo:qsv               cargo:qsv
register_package cuda                   nvcc              -                          -                       -                       cuda
register_package cue                    cue               cue                        -                       -                       cue
register_package cypher                 cypher-shell      cypher-shell               -                       -                       -
register_package dhall                  dhall             dhall                      -                       -                       dhall
register_package dockerfile             docker            docker                     docker.io               docker                  docker
register_package flatbuffers            flatc             flatbuffers                flatbuffers-compiler    flatbuffers-compiler    flatbuffers
register_package flex                   flex              flex                       flex                    flex                    flex
register_package github-actions         actionlint        actionlint                 -                       -                       actionlint
register_package gitlab-ci              gitlab-ci-local   gitlab-ci-local            npm:gitlab-ci-local     npm:gitlab-ci-local     npm:gitlab-ci-local
register_package glsl                   glslangValidator  glslang                    glslang-tools           glslang                 glslang
register_package graphql                node              node                       nodejs                  nodejs                  nodejs
register_package graphql-sdl            graphql-inspector npm:@graphql-inspector/cli npm:@graphql-inspector/cli npm:@graphql-inspector/cli npm:@graphql-inspector/cli
register_package hcl                    hcl2json          hcl2json                   -                       -                       -
register_package helm-templates         helm              helm                       -                       helm                    helm
register_package jmespath               jp                jmespath/jmespath/jp       -                       -                       -
register_package jq                     jq                jq                         jq                      jq                      jq
register_package json5                  json5             npm:json5                  npm:json5               npm:json5               npm:json5
register_package jsonc                  biome             biome                      npm:@biomejs/biome      npm:@biomejs/biome      biome
register_package jsonnet                jsonnet           jsonnet                    jsonnet                 -                       jsonnet
register_package kcl                    kcl               kcl-lang/tap/kcl           -                       -                       -
register_package kubernetes-manifests   kubectl           kubernetes-cli             -                       -                       kubectl
register_package lalrpop                lalrpop           cargo:lalrpop              cargo:lalrpop           cargo:lalrpop           cargo:lalrpop
register_package latex                  pdflatex          brew:cask:basictex         texlive-latex-base      texlive-latex           texlive-latex
register_package make                   make              make                       make                    make                    make
register_package markdown               cmark-gfm         cmark-gfm                  cmark-gfm               cmark-gfm               cmark-gfm
register_package meson                  meson             meson                      meson                   meson                   meson
register_package nickel                 nickel            nickel                     cargo:nickel-lang-cli   cargo:nickel-lang-cli   cargo:nickel-lang-cli
register_package nix                    nix               -                          -                       -                       nix
register_package openapi                redocly           redocly-cli                npm:@redocly/cli        npm:@redocly/cli        npm:@redocly/cli
register_package openqasm               openqasm3         pip:openqasm3              pip:openqasm3           pip:openqasm3           pip:openqasm3
register_package pkl                    pkl               pkl                        -                       -                       -
register_package plpgsql                psql              postgresql                 postgresql-client       postgresql              postgresql
register_package prolog                 swipl             swi-prolog                 swi-prolog              pl                      swi-prolog
register_package promql                 promtool          prometheus                 prometheus              -                       prometheus
register_package protobuf               protoc            protobuf                   protobuf-compiler       protobuf-compiler       protobuf
register_package r                      Rscript           r                          r-base                  R                       r
register_package ragel                  ragel             ragel                      ragel                   ragel                   ragel
register_package regex                  rg                ripgrep                    ripgrep                 ripgrep                 ripgrep
register_package solidity               forge             foundry                    -                       -                       -
register_package sparql                 arq               jena                       -                       -                       -
register_package sql                    sqlite3           sqlite                     sqlite3                 sqlite                  sqlite
register_package starlark               starlark          starlark-rust              cargo:starlark_bin      cargo:starlark_bin      cargo:starlark_bin
register_package systemverilog          verilator         verilator                  verilator               verilator               verilator
register_package terraform-hcl          terraform         hashicorp/tap/terraform    -                       -                       terraform
register_package thrift                 thrift            thrift                     thrift-compiler         thrift                  thrift
register_package toml                   taplo             taplo                      cargo:taplo-cli         cargo:taplo-cli         taplo-cli
register_package tree-sitter            tree-sitter       tree-sitter-cli            cargo:tree-sitter-cli   cargo:tree-sitter-cli   tree-sitter-cli
register_package triton                 triton            -                          pip:triton              pip:triton              pip:triton
register_package tsql                   sqlcmd            sqlcmd                     -                       -                       -
register_package typst                  typst             typst                      cargo:typst-cli         cargo:typst-cli         typst
register_package verilog                iverilog          icarus-verilog             iverilog                iverilog                iverilog
register_package vhdl                   ghdl              brew:cask:ghdl             ghdl                    ghdl                    ghdl
register_package vyper                  vyper             pip:vyper                  pip:vyper               pip:vyper               pip:vyper
register_package wgsl                   naga              naga-cli                   cargo:naga-cli          cargo:naga-cli          cargo:naga-cli
register_package wit                    wasm-tools        wasm-tools                 cargo:wasm-tools        cargo:wasm-tools        cargo:wasm-tools
register_package xml                    xmllint           libxml2                    libxml2-utils           libxml2                 libxml2
register_package xpath                  xidel             xidel                      -                       -                       -
register_package xquery                 basex             basex                      basex                   -                       -
register_package xslt                   xsltproc          libxslt                    xsltproc                libxslt                 libxslt
register_package yaml                   yq                yq                         -                       -                       go-yq

install_julia() {
  case "$PACKAGE_MANAGER" in
    brew) run_command brew install julia ;;
    apt|dnf|pacman) install_from_table julia julia julia julia ;;
    *) run_command sh -c 'curl -fsSL https://install.julialang.org | sh' ;;
  esac
}

register_custom julia  julia  install_julia "Julia via system package or juliaup"

register_manual hlsl   dxc    "https://github.com/microsoft/DirectXShaderCompiler/releases"
register_manual motoko moc    "https://internetcomputer.org/docs/current/developer-docs/getting-started/install/"
register_manual move   move   "https://docs.sui.io/guides/developer/getting-started/sui-install"
register_manual noir   nargo  "https://noir-lang.org/docs/getting_started/quick_start"
