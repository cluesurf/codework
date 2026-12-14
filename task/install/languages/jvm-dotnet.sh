# JVM, .NET, Dart, Haxe, and managed runtime toolchains.

CURRENT_FAMILY="jvm-dotnet"

#                slug         probe      brew              apt            dnf                    pacman
register_package ballerina    bal        ballerina         -              -                      -
register_package clojure      clojure    clojure           clojure        -                      clojure
register_package dart         dart       dart-sdk          -              -                      -
register_package gdscript     godot      brew:cask:godot   -              godot                  godot
register_package gradle-dsl   gradle     gradle            gradle         -                      gradle
register_package groovy       groovy     groovy            groovy         -                      groovy
register_package java         javac      openjdk           default-jdk    java-21-openjdk-devel  jdk-openjdk
register_package kotlin       kotlinc    kotlin            -              -                      kotlin
register_package pony         ponyc      ponyc             -              -                      -
register_package scala        scala-cli  scala-cli         -              -                      -

install_dotnet() {
  install_from_table dotnet dotnet-sdk-8.0 dotnet-sdk-8.0 dotnet-sdk
}

install_haxe() {
  install_from_table haxe haxe haxe haxe
}

register_custom csharp dotnet install_dotnet ".NET SDK (C#)"
register_custom fsharp dotnet install_dotnet ".NET SDK (F#)"
register_custom vbnet  dotnet install_dotnet ".NET SDK (Visual Basic .NET)"
register_custom haxe   haxe   install_haxe   "Haxe compiler"
