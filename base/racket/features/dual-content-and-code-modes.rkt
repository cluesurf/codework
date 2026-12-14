#lang scribble/base

@(define items '("Ada" "Lin"))

@title{Team Roster}

@(apply itemlist
        (for/list ([name (in-list items)])
          @item{@name}))
