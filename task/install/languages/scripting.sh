# Scripting, shell, and web toolchains.

CURRENT_FAMILY="scripting"

#                slug            probe        brew                 apt            dnf          pacman
register_package assemblyscript  asc          npm:assemblyscript   npm:assemblyscript npm:assemblyscript npm:assemblyscript
register_package fennel          fennel       fennel               fennel         fennel       fennel
register_package gw-basic        pcbasic      pip:pcbasic          pip:pcbasic    pip:pcbasic  pip:pcbasic
register_package icon            icont        icon                 icont          -            -
register_package janet           janet        janet                -              janet        janet-lang
register_package javascript      node         node                 nodejs         nodejs       nodejs
register_package less            lessc        npm:less             npm:less       npm:less     npm:less
register_package lua             luajit       luajit               luajit         luajit       luajit
register_package luau            luau         luau                 -              -            -
register_package micropython     micropython  micropython          micropython    micropython  micropython
register_package nushell         nu           nushell              cargo:nu       cargo:nu     nushell
register_package perl            perl         perl                 perl           perl         perl
register_package php             php          php                  php-cli        php-cli      php
register_package postscript      gs           ghostscript          ghostscript    ghostscript  ghostscript
register_package python          python3      python               python3        python3      python
register_package raku            raku         rakudo-star          rakudo         rakudo       rakudo
register_package rescript        rescript     npm:rescript         npm:rescript   npm:rescript npm:rescript
register_package rexx            rexx         regina-rexx          regina-rexx    -            -
register_package ruby            ruby         ruby                 ruby-full      ruby         ruby
register_package sass            sass         dart-sass            npm:sass       npm:sass     npm:sass
register_package scss            sass         dart-sass            npm:sass       npm:sass     npm:sass
register_package shell           bash         bash                 bash           bash         bash
register_package snobol          snobol4      snobol4              -              -            -
register_package stylus          stylus       npm:stylus           npm:stylus     npm:stylus   npm:stylus
register_package typescript      node         node                 nodejs         nodejs       nodejs

install_bun() {
  if [ "$PACKAGE_MANAGER" = "brew" ]; then
    run_command brew install bun
  else
    run_command sh -c 'curl -fsSL https://bun.sh/install | bash'
  fi
}

install_deno() {
  case "$PACKAGE_MANAGER" in
    brew|pacman) install_from_table deno - - deno ;;
    *) run_command sh -c 'curl -fsSL https://deno.land/install.sh | sh' ;;
  esac
}

register_custom bun  bun  install_bun  "Bun via brew or bun.sh/install"
register_custom deno deno install_deno "Deno via brew, pacman, or deno.land/install.sh"
