mtype = { Red, Yellow, Green };

inline nextLight(light, next) {
  if
  :: light == Red -> next = Green
  :: light == Green -> next = Yellow
  :: light == Yellow -> next = Red
  fi;
}

init {
  mtype s1, s2, s3;
  nextLight(Red, s1);
  nextLight(s1, s2);
  nextLight(s2, s3);
  assert(s1 == Green && s2 == Yellow && s3 == Red);
}
