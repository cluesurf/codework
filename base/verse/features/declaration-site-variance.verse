animal := class:
    Species() : string = "animal"

dog := class(animal):
    Species<override>() : string = "dog"

# Return position makes t covariant; parameter position makes t contravariant.
producer(t : type) := interface:
    Read() : t

consumer(t : type) := interface:
    Accept(Value : t) : string

dog_producer := class(producer(dog)):
    Read<override>() : dog = dog{}

animal_consumer := class(consumer(animal)):
    Accept<override>(Value : animal) : string = Value.Species()

RunVariance() : tuple(string, string) =
    AsAnimalProducer : producer(animal) = dog_producer{}
    AsDogConsumer : consumer(dog) = animal_consumer{}
    (AsAnimalProducer.Read().Species(), AsDogConsumer.Accept(dog{}))
