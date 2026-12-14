class SecretCounter
protected
  discrete Integer count(start = 0);
public
  discrete Integer value(start = 0);
  input Boolean tick = false;
algorithm
  when tick then
    count := pre(count) + 1;
    value := count;
  end when;
end SecretCounter;

model SecretCounterDemo
  SecretCounter counter(tick = sample(0, 1));
  // External access to counter.count is rejected because it is protected
  Integer current = counter.value;
end SecretCounterDemo;
