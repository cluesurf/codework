#!/bin/sh

http_label() {
  case "$1" in
    200) printf 'ok\n' ;;
    404) printf 'not_found\n' ;;
    500) printf 'server_error\n' ;;
    *) printf 'other\n' ;;
  esac
}

http_label 200
http_label 404
http_label 418
