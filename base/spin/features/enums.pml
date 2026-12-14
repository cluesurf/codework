mtype = { Red, Yellow, Green };

inline nextLight(light, next) {
  if
  :: light == Red -> next = Green
  :: light == Green -> next = Yellow
  :: light == Yellow -> next = Red
  fi
}

init {
  mtype s;
  nextLight(Red, s);
  assert(s == Green)
}
