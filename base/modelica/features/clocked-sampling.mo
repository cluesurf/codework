model ClockedSampling
  constant Integer data[4] = {10, 20, 30, 40};
  constant Boolean mask[4] = {true, false, true, false};
  Integer step(start = 1);
  Integer baseStream;
  Integer sampled;
  Integer held;
equation
  when Clock(1.0) then
    step = if pre(step) < 4 then pre(step) + 1 else 4;
    baseStream = data[step];
  end when;
  // Sub-clocked stream active only when mask[step] is true (10, 30)
  sampled = sample(baseStream, Clock(mask[step]));
  // Reconstructs a base-rate stream holding the last sampled value
  held = hold(sampled);
end ClockedSampling;
