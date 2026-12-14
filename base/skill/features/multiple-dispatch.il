; Generic collide dispatches on runtime types of both arguments
defclass(Asteroid () ())
defclass(Ship () ())

defgeneric(collide (a b))
defmethod(collide ((a Asteroid) (b Ship)) "hull-impact")
defmethod(collide ((a Ship) (b Asteroid)) "shield-deflect")
defmethod(collide ((a Asteroid) (b Asteroid)) "fragment")
defmethod(collide ((a Ship) (b Ship)) "dock")

printf("%s\n" collide(makeInstance('Asteroid) makeInstance('Ship)))
