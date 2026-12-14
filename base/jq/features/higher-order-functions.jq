def applyTwice(fn; $value):
  $value | fn | fn;

applyTwice(. + 3; 4)
