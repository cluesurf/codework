let probeCount = ref(0);

let safeDivides = (divisor, dividend) =>
  divisor != 0 && dividend mod divisor == 0;

let probeSideEffect = () => {
  probeCount := probeCount^ + 1;
  true;
};

let () = {
  let divides = safeDivides(0, 10);
  let shortCircuited = true || probeSideEffect();
  assert(!divides);
  assert(shortCircuited && probeCount^ == 0);
  Printf.printf("divides=%b short=%b probes=%d\n", divides, shortCircuited, probeCount^);
};
