namespace VarianceDemo;

type
  Animal = public class end;
  Dog = public class(Animal) end;

  IProducer<out T> = public interface
    method Read: T;
  end;

  IConsumer<in T> = public interface
    method Accept(value: T);
  end;

method CheckVariance(dogProd: IProducer<Dog>; animalCons: IConsumer<Animal>);
begin
  var animalProd: IProducer<Animal> := dogProd;
  var dogCons: IConsumer<Dog> := animalCons;
  dogCons.Accept(new Dog);
  var animal := animalProd.Read;
end;

end.
