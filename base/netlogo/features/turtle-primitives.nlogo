to-report trace-square
  clear-all
  let vertices []
  let final-heading 0
  create-turtles 1 [
    setxy 0 0
    set heading 0
    pen-down
    repeat 4 [
      forward 10
      right 90
      set vertices lput (list (round xcor) (round ycor)) vertices
    ]
    set final-heading heading
  ]
  report (list vertices final-heading)
end
