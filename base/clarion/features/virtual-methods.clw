  PROGRAM
  MAP
  END
Animal CLASS,TYPE
Sound    PROCEDURE(),STRING,VIRTUAL
       END
Dog    CLASS(Animal),TYPE
Sound    PROCEDURE(),STRING,DERIVED
       END
Cat    CLASS(Animal),TYPE
Sound    PROCEDURE(),STRING,DERIVED
       END
dogObj Dog
catObj Cat
petRef &Animal

  CODE
  petRef &= dogObj; MESSAGE(petRef.Sound())
  petRef &= catObj; MESSAGE(petRef.Sound())

Animal.Sound PROCEDURE()
  CODE
  RETURN '...'

Dog.Sound PROCEDURE()
  CODE
  RETURN 'woof'

Cat.Sound PROCEDURE()
  CODE
  RETURN 'meow'
