def Unit : Type := sig ()

def recordPing : Unit := ()
def done : Unit := recordPing

def sameAsUnit : Id Unit done () := refl ()
