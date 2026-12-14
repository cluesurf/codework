#!/usr/bin/env bash

http_label() {
  case "$1" in
    200) printf 'OK\n' ;;
    404) printf 'Not Found\n' ;;
    500) printf 'Server Error\n' ;;
    *) printf 'other\n' ;;
  esac
}

http_label 200
http_label 404
http_label 418
