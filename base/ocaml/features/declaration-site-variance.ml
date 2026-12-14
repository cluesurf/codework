type animal = < species : string >
type dog = < species : string ; bark : string >

type +'a producer = { read : unit -> 'a }
type -'a consumer = { accept : 'a -> unit }

let dog_value : dog =
  object
    method species = "dog"
    method bark = "woof"
  end

let () =
  let dog_producer : dog producer = { read = (fun () -> dog_value) } in
  let animal_producer = (dog_producer :> animal producer) in
  assert ((animal_producer.read ())#species = "dog");
  let seen = ref "" in
  let animal_consumer : animal consumer = { accept = (fun a -> seen := a#species) } in
  let dog_consumer = (animal_consumer :> dog consumer) in
  dog_consumer.accept dog_value;
  assert (!seen = "dog")
