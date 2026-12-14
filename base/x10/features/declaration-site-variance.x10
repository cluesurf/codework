public class DeclarationSiteVariance {
    static class Animal {
        public def species(): String = "animal";
    }
    static class Dog extends Animal {
        public def species(): String = "dog";
    }
    static interface Producer[+T] {
        def read(): T;
    }
    static interface Consumer[-T] {
        def accept(value: T): void;
    }
    static class DogProducer implements Producer[Dog] {
        public def read(): Dog = new Dog();
    }
    static class AnimalConsumer implements Consumer[Animal] {
        public def accept(value: Animal): void { Console.OUT.println(value.species()); }
    }

    public static def main(args: Rail[String]) {
        val producer: Producer[Animal] = new DogProducer();
        val consumer: Consumer[Dog] = new AnimalConsumer();
        Console.OUT.println(producer.read().species());
        consumer.accept(new Dog());
        // val bad: Producer[Dog] = producer; // compile error: incompatible variance
    }
}
