export function classify(temperature: number): "hot" | "mild" | "cold" {
  const tier = temperature >= 30 ? "hot" : temperature >= 15 ? "mild" : "cold";
  return tier;
}

export function WeatherTag({ temperature }: { temperature: number }) {
  const tier = classify(temperature);
  return <span data-tier={tier}>{tier}</span>;
}

console.log(classify(32), classify(20), classify(5));
