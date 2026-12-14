comment Double-quoted words are interned symbols compared by identity;
vars left right other;
"ready" -> left;
"ready" -> right;
"paused" -> other;
left == right =>
left == other =>
