# Janet's `+` dispatches to the `:+` metamethod on table prototypes.
(def vec2-proto @{})

(put vec2-proto :+
  (fn [left right]
    (table/setproto
      @{:x (+ (left :x) (right :x))
        :y (+ (left :y) (right :y))}
      vec2-proto)))

(defn make-vec2 [x y]
  (table/setproto @{:x x :y y} vec2-proto))

(def sum-vector (+ (make-vec2 1 2) (make-vec2 3 4)))
(printf "Vec2(%d, %d)" (sum-vector :x) (sum-vector :y)) # Vec2(4, 6)
